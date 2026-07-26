-- Fix double keypresses (Enter/Backspace) over SSH/Kitty
return {
  {
    "LazyVim/LazyVim",
    init = function()
      if vim.env.SSH_CONNECTION then
        vim.api.nvim_create_autocmd("UIEnter", {
          callback = function()
            io.stdout:write("\027[>1u")
          end,
        })
        vim.api.nvim_create_autocmd("VimLeavePre", {
          callback = function()
            io.stdout:write("\027[<1u")
          end,
        })
      end
    end,
  },
}
