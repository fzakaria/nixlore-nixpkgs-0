From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdotool: 3.20211022.1 -> 4.20260303.1
Date: Sun, 18 Jan 2026 11:59:29 +0000
Message-ID: <466719.c3765216050@nixpkgs.nixlore.dev>
In-Reply-To: <466719@nixpkgs.nixlore.dev>
References: <466719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466719#issuecomment-3765216050
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spacedrive` is the only new failure which wants version 3 instead of 4 of `xdotool`.
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466719`
Commit: `b8615eb2116bd9ec929a98f6ce8129f1f4a4e75b`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- clipit
- flashfocus
- flashfocus.dist
- herbstluftwm
- herbstluftwm.doc
- herbstluftwm.man
- spacedrive

  :white_check_mark: 105 packages built:

- autotiling
- autotiling.dist
- cinnamon-screensaver
- clipmenu
- emote
- espanso
- fff
- fontpreview
- giph
- git-credential-manager
- i3
- i3-balance-workspace
- i3-balance-workspace.dist
- i3-layout-manager
- i3-resurrect
- i3-resurrect.dist
- i3-swallow
- i3-swallow.dist
- i3-wk-switch
- i3.debug
- i3a
- i3a.dist
- i3altlayout
- i3altlayout.dist
- jumpapp
- keepass
- keepmenu
- keepmenu.dist
- keeweb
- keynav
- kitti3
- kitti3.dist
- kodiPackages.steam-launcher
- libinput-gestures
- nwg-displays
- nwg-displays.dist
- nwg-panel
- nwg-panel.dist
- nwg-wrapper
- nwg-wrapper.dist
- pass
- pass-wayland
- passExtensions.pass-audit
- passExtensions.pass-audit.dist
- passExtensions.pass-audit.man
- passExtensions.pass-import
- passExtensions.pass-import.dist
- passff-host
- polybarFull
- powerline (python313Packages.powerline)
- powerline.dist (python313Packages.powerline.dist)
- python312Packages.bundlewrap-pass
- python312Packages.bundlewrap-pass.dist
- python312Packages.dragonfly
- python312Packages.dragonfly.dist
- python312Packages.i3ipc
- python312Packages.i3ipc.dist
- python312Packages.keyring-pass
- python312Packages.keyring-pass.dist
- python312Packages.powerline
- python312Packages.powerline.dist
- python312Packages.py3status
- python312Packages.py3status.dist
- python313Packages.bundlewrap-pass
- python313Packages.bundlewrap-pass.dist
- python313Packages.dragonfly
- python313Packages.dragonfly.dist
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python313Packages.keyring-pass
- python313Packages.keyring-pass.dist
- python313Packages.py3status
- python313Packages.py3status.dist
- qtpass
- raiseorlaunch
- raiseorlaunch.dist
- reaper
- rmenu
- rofi-emoji
- rofi-pass
- rofi-pass-wayland
- rofi-rbw-x11
- rofi-rbw-x11.dist
- rofimoji
- rofimoji.dist
- rustdesk
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- smile
- snippetexpander
- snippetexpanderd
- snippetexpanderx
- steamtinkerlaunch
- steamtinkerlaunch.steamcompattool
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- tdrop
- tessen
- tmuxPlugins.pass
- windsend-rs
- wofi-pass
- x11docker
- xdotool
- xkb-switch-i3

---

Error logs: `x86_64-linux`

clipit
<pre>      |                                    |
      |                                    gboolean (*)(void) {aka int (*)(void)}
In file included from /nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib/giochannel.h:35,
                 from /nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib.h:56,
                 from main.c:29:
/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib/gmain.h:935:54: note: expected &#x27;GSourceFunc&#x27; {aka &#x27;int (*)(void *)&#x27;} but argument is of type &#x27;gboolean (*)(void)&#x27; {aka &#x27;int (*)(void)&#x27;}
  935 |                                      GSourceFunc     function,
      |                                      ~~~~~~~~~~~~~~~~^~~~~~~~
In file included from main.c:41:
manage.h:27:10: note: &#x27;show_search&#x27; declared here
   27 | gboolean show_search();
      |          ^~~~~~~~~~~
/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0/glib/gmain.h:200:20: note: &#x27;GSourceFunc&#x27; declared here
  200 | typedef gboolean (*GSourceFunc)       (gpointer user_data);
      |                    ^~~~~~~~~~~
make[2]: *** [Makefile:455: main.o] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:449: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:388: all] Error 2</pre>

flashfocus
<pre>adding &#x27;flashfocus-2.4.1.data/scripts/nc_flash_window&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/METADATA&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/WHEEL&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/entry_points.txt&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/top_level.txt&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built flashfocus-2.4.1-py3-none-any.whl
Finished creating a wheel...
/build/flashfocus-2.4.1/dist /build/flashfocus-2.4.1
Unpacking to: unpacked/flashfocus-2.4.1...OK
Repacking wheel as ./flashfocus-2.4.1-py3-none-any.whl...OK
/build/flashfocus-2.4.1
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for flashfocus-2.4.1-py3-none-any.whl
  - marshmallow&lt;4.0,&gt;=2.15 not satisfied by version 4.1.2</pre>

herbstluftwm
<pre>[ 93%] Building CXX object src/CMakeFiles/herbstluftwm.dir/x11-types.cpp.o
[ 94%] Building CXX object src/CMakeFiles/herbstluftwm.dir/x11-utils.cpp.o
[ 95%] Building CXX object src/CMakeFiles/herbstluftwm.dir/xconnection.cpp.o
[ 97%] Building CXX object src/CMakeFiles/herbstluftwm.dir/xkeygrabber.cpp.o
[ 98%] Building CXX object src/CMakeFiles/herbstluftwm.dir/xmainloop.cpp.o
/build/herbstluftwm-0.9.5/src/xconnection.cpp: In function &#x27;std::string iso_8859_1_to_utf8(const char*)&#x27;:
/build/herbstluftwm-0.9.5/src/xconnection.cpp:295:9: error: &#x27;uint8_t&#x27; was not declared in this scope
  295 |         uint8_t ch = source[i];
      |         ^~~~~~~
/build/herbstluftwm-0.9.5/src/xconnection.cpp:15:1: note: &#x27;uint8_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
   14 | #include &quot;globals.h&quot;
  +++ |+#include &lt;cstdint&gt;
   15 |
/build/herbstluftwm-0.9.5/src/xconnection.cpp:296:13: error: &#x27;ch&#x27; was not declared in this scope
  296 |         if (ch &lt; 0x80) {
      |             ^~
make[2]: *** [src/CMakeFiles/herbstluftwm.dir/build.make:891: src/CMakeFiles/herbstluftwm.dir/xconnection.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:225: src/CMakeFiles/herbstluftwm.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

spacedrive
<pre>setting RPATH to: /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive
searching for dependencies of /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive/libavutil.so.59.39.100
    libva-drm.so.2 -&gt; found: /nix/store/di7bw2c9hphy9cnjdwbswfcq24l5bvpx-libva-2.22.0/lib
    libva.so.2 -&gt; found: /nix/store/di7bw2c9hphy9cnjdwbswfcq24l5bvpx-libva-2.22.0/lib
setting RPATH to: /nix/store/di7bw2c9hphy9cnjdwbswfcq24l5bvpx-libva-2.22.0/lib
searching for dependencies of /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive/libavcodec.so.61.19.100
    libswresample.so.5 -&gt; found: /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive
    libavutil.so.59 -&gt; found: /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive
    libva.so.2 -&gt; found: /nix/store/di7bw2c9hphy9cnjdwbswfcq24l5bvpx-libva-2.22.0/lib
setting RPATH to: /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive:/nix/store/di7bw2c9hphy9cnjdwbswfcq24l5bvpx-libva-2.22.0/lib
searching for dependencies of /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive/libswscale.so.8.3.100
    libavutil.so.59 -&gt; found: /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive
setting RPATH to: /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive
searching for dependencies of /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive/libswresample.so.5.3.100
    libavutil.so.59 -&gt; found: /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive
setting RPATH to: /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/lib/Spacedrive
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxdo.so.3 wanted by /nix/store/qfr2h6fw142rhslpjk7lsrd8msj7riyk-spacedrive-0.4.3/bin/spacedrive
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>
