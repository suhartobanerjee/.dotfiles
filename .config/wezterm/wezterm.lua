-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices.

-- Maximise on open
local mux = wezterm.mux
wezterm.on("gui-startup", function(cmd)
    local tab, pane, window = mux.spawn_window(cmd or {})
    window:gui_window():maximize()
end)

-- or, changing the font size and color scheme.
config.font_size = 18
-- config.color_scheme = 'Gruvbox Material (Gogh)'
config.color_scheme = 'Catppuccin Mocha'
config.window_padding = {
    left = 0,
    right = 0,
    top = 0,
    bottom = 0,
}

-- setting font
config.font = wezterm.font 'NotoMono Nerd Font Mono'

-- disabling the bell
config.audible_bell = "Disabled"

-- Finally, return the configuration to wezterm:
return config
