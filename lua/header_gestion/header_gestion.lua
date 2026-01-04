-- ~/.config/nvim/lua/plugins/create_header.lua
local M = {}

function M.create_define()
    local full_path = vim.fn.expand('%:t')
    local size = vim.fn.wordcount()
    local nb_word = size.words
    local my_info = full_path .. " " .. tostring(nb_word) .. "\n"
    vim.api.nvim_out_write(my_info)
    if nb_word > 0 then
        return
    else
        local the_define = string.upper(full_path)
        local the_define = the_define:gsub("%.", "_")
        local write_header = {"#ifndef " .. the_define,
                              "#define " .. the_define,
                              "",
                              "#endif // " .. the_define
                            }
        vim.fn.append(0, write_header)
        vim.api.nvim_buf_set_lines(
            0,
            -2,
            -1,
            false,
            {}
        )
        vim.fn.setpos(".", {0,3,0,0})
    end
end


function M.setup()
    opts = opts or {}

    -- Create the user command
    vim.api.nvim_create_user_command("CreateDefine", M.create_define, {})

    -- Set up a key mapping
    -- Use opts.keymap if provided, otherwise default to '<leader>hw'
    local keymap = opts.keymap or "<leader>cb"

    -- Create the keymap
    vim.keymap.set("n", keymap, M.create_define, {
        desc = "add header for the .h file",
        silent = false, -- Prevents the command from being echoed in the command line
    })
end

return M

