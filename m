From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprutils: 0.9.0 -> 0.10.0, add logger as maintainer
Date: Sun, 05 Oct 2025 00:55:27 +0000
Message-ID: <448674.c3368643620@nixpkgs.nixlore.dev>
In-Reply-To: <448674@nixpkgs.nixlore.dev>
References: <448674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448674#issuecomment-3368643620
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448674`
Commit: `8062a9ec0229033aa9a3a1a2cb4ef45ed62ede03`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit

  :white_check_mark: 44 packages built:

- aquamarine
- aquamarine.dev
- grimblast
- hdrop
- hyprcursor
- hyprcursor.dev
- hyprcursor.lib
- hyprgraphics
- hyprgraphics.dev
- hypridle
- hyprland
- hyprland-qt-support
- hyprland-qtutils
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprlang
- hyprlang.dev
- hyprlock
- hyprmagnifier
- hyprpanel
- hyprpaper
- hyprpicker
- hyprpolkitagent
- hyprshade
- hyprshade.dist
- hyprshot
- hyprsunset
- hyprsysteminfo
- hyprutils
- hyprutils.dev
- nwg-panel
- nwg-panel.dist
- xdg-desktop-portal-hyprland

**Summary**: ✅ 44 packages built successfully, ❌ 3 hyprland plugins failed to build. The plugin failures appear to be due to API compatibility issues with the new hyprutils version (this is expected as v0.10.0 breaks ABI according to release notes). The core hyprutils library and most dependent packages (including hyprland, hyprlock, hypridle, etc.) build correctly.
