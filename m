From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypr*,aquamarine,xdg-desktop-portal-hyprland: build using gcc15
Date: Tue, 22 Jul 2025 11:39:18 +0000
Message-ID: <427418.c3102349169@nixpkgs.nixlore.dev>
In-Reply-To: <427418@nixpkgs.nixlore.dev>
References: <427418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427418#issuecomment-3102349169
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427418`
Commit: `b51891ed50db445e9b4f18d0a3ecff22e790eabb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hyprlandPlugins.hyprsplit

  :white_check_mark: 47 packages built:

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
- hyprland-protocols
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
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprlang
- hyprlang.dev
- hyprlock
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
- hyprwayland-scanner
- nwg-panel
- nwg-panel.dist
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprsplit
<pre>    prefix       : /nix/store/yylqaqs3lndbl8fyscviw7prywj1ygfh-hyprsplit-0.49.0
    sbindir      : /nix/store/yylqaqs3lndbl8fyscviw7prywj1ygfh-hyprsplit-0.49.0/sbin
    wrap_mode    : nodownload

Found ninja-1.12.1 at /nix/store/ac8gl7n529sp9684hwxpsbmjbgpjkvf4-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/lapr075aaqyqrklf6hnsajfcxnpl12xb-hyprland-0.50.1-dev/include -I/nix/store/lapr075aaqyqrklf6hnsajfcxnpl12xb-hyprland-0.50.1-dev/include/hyprland/protocols -I/nix/store/lapr075aaqyqrklf6hnsajfcxnpl12xb-hyprland-0.50.1-dev/include/hyprland -I/nix/store/6h3khw669m4vw175lvgvvrwcb0df45rq-pixman-0.46.2/include/pixman-1 -I/nix/store/54vm0ic6q968535p80mcyylfsfil77n6-libdrm-2.4.124-dev/include -I/nix/store/54vm0ic6q968535p80mcyylfsfil77n6-libdrm-2.4.124-dev/include/libdrm -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
../src/main.cpp: In function 'SDispatchResult swapActiveWorkspaces(std::string)':
../src/main.cpp:209:22: error: 'class CWorkspace' has no member named 'moveToMonitor'
  209 |         PWORKSPACEA->moveToMonitor(PMON2->m_id);
      |                      ^~~~~~~~~~~~~
../src/main.cpp:234:22: error: 'class CWorkspace' has no member named 'moveToMonitor'
  234 |         PWORKSPACEB->moveToMonitor(PMON1->m_id);
      |                      ^~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>
