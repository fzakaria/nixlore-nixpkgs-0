From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aquamarine: 0.9.5 -> 0.10.0; hyprutils: 0.10.2 -> 0.10.3
Date: Mon, 24 Nov 2025 09:22:37 +0000
Message-ID: <464503.c3569718107@nixpkgs.nixlore.dev>
In-Reply-To: <464503@nixpkgs.nixlore.dev>
References: <464503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464503#issuecomment-3569718107
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464503`
Commit: `a8cbb10fdaf2bb21d18f721e9f6dda14694c7533`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hyprmagnifier

  :white_check_mark: 52 packages built:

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
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprlang
- hyprlang.dev
- hyprlauncher
- hyprlock
- hyprpanel
- hyprpaper
- hyprpicker
- hyprpolkitagent
- hyprpwcenter
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- hyprsunset
- hyprsysteminfo
- hyprtoolkit
- hyprutils
- hyprutils.dev
- hyprwire
- nwg-panel
- nwg-panel.dist
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprmagnifier
<pre>[ 48%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/wlr-layer-shell-unstable-v1.cpp.o
[ 52%] Building CXX object CMakeFiles/hyprmagnifier.dir/src/helpers/PoolBuffer.cpp.o
[ 56%] Building CXX object CMakeFiles/hyprmagnifier.dir/src/hyprmagnifier.cpp.o
[ 60%] Building CXX object CMakeFiles/hyprmagnifier.dir/src/helpers/Monitor.cpp.o
[ 64%] Building CXX object CMakeFiles/hyprmagnifier.dir/src/main.cpp.o
[ 68%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/wayland.cpp.o
[ 72%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/wlr-screencopy-unstable-v1.cpp.o
[ 76%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/fractional-scale-v1.cpp.o
[ 80%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/xdg-shell.cpp.o
[ 84%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/linux-dmabuf-v1.cpp.o
[ 88%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/viewporter.cpp.o
[ 92%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/tablet-v2.cpp.o
[ 96%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/cursor-shape-v1.cpp.o
[100%] Linking CXX executable hyprmagnifier
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: /nix/store/bk9iaid68a8kh99qzhdh56p9lswzl1xf-hyprutils-0.10.3/lib/libhyprutils.so: undefined reference to `std::__format::__with_encoding_conversion(std::locale const&amp;)@GLIBCXX_3.4.34&#x27;
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: /nix/store/bk9iaid68a8kh99qzhdh56p9lswzl1xf-hyprutils-0.10.3/lib/libhyprutils.so: undefined reference to `std::__format::__locale_encoding_to_utf8(std::locale const&amp;, std::basic_string_view&lt;char, std::char_traits&lt;char&gt; &gt;, void*)@GLIBCXX_3.4.34&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/hyprmagnifier.dir/build.make:399: hyprmagnifier] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprmagnifier.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
