From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdotool: 3.20211022.1 -> 4.20260303.1 and adopt package
Date: Wed, 10 Jun 2026 03:49:52 +0000
Message-ID: <530193.c4666276737@nixpkgs.nixlore.dev>
In-Reply-To: <530193@nixpkgs.nixlore.dev>
References: <530193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530193#issuecomment-4666276737
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530193`
Commit: `6cf680a8f193c24e49cf8d7050f6cb1edc02a159`

---
### `x86_64-linux`

  :x: 27 packages failed to build:

- autotiling
- flashfocus
- herbstluftwm
- i3
- i3-balance-workspace
- i3-layout-manager
- i3-resurrect
- i3-swallow
- i3-wk-switch
- i3a
- i3altlayout
- kitti3
- nwg-displays
- nwg-panel
- nwg-wrapper
- polybarFull
- powerline (python313Packages.powerline)
- python313Packages.i3ipc
- python313Packages.py3status
- python314Packages.i3ipc
- python314Packages.powerline
- python314Packages.py3status
- raiseorlaunch
- spacedrive
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- xkb-switch-i3

  :white_check_mark: 57 packages built:

- alfis
- backintime (backintime-qt)
- cinnamon-screensaver
- clipmenu
- emote
- espanso
- fff
- fontpreview
- giph
- git-credential-manager
- goose-cli
- jumpapp
- keepass
- keepmenu
- keeweb
- keynav
- kodiPackages.steam-launcher
- libinput-gestures
- mouser
- murmure
- pass
- pass-wayland
- passExtensions.pass-audit
- passExtensions.pass-import
- passff-host
- python313Packages.bundlewrap-pass
- python313Packages.dragonfly
- python313Packages.keyring-pass
- python314Packages.bundlewrap-pass
- python314Packages.dragonfly
- python314Packages.keyring-pass
- qtpass
- reaper
- rmenu
- rofi-emoji
- rofi-pass
- rofi-pass-wayland
- rofi-rbw-x11
- rofimoji
- rustdesk
- rustdesk-flutter
- smile
- snippetexpander
- snippetexpanderd
- snippetexpanderx
- steamtinkerlaunch
- surf-display
- tdrop
- tessen
- tmuxPlugins.pass
- voxtype
- voxtype-onnx
- voxtype-vulkan
- windsend-rs
- wofi-pass
- x11docker
- xdotool

---

Error logs: `x86_64-linux`

herbstluftwm
<pre>4
Client command [&#x27;get_attr&#x27;, &#x27;tags.4.name&#x27;] succeeded with output:
orig3
--------------------------- Captured stdout teardown ---------------------------
Client command [&#x27;version&#x27;] succeeded with output:
herbstluftwm 0.9.5
Copyright (c) 2011-2021 Thorsten Wißmann
Released under the Simplified BSD License
xrandr support: on
xinerama support: on

Client command [&#x27;echo&#x27;, &#x27;ping before shutdown&#x27;] succeeded with output:
ping before shutdown

--------------------------- Captured stderr teardown ---------------------------
interrupted by signal 15
/build/herbstluftwm-0.9.5/src/main.cpp: 360: Interrupted by signal 15
=========================== short test summary info ============================
ERROR ../tests/test_tags.py::test_index_change[5-4-2] - Exception: herbstluftwm did not quit on sigterm and had to be killed
========== 2147 passed, 205 deselected, 1 error in 1511.91s (0:25:11) ==========</pre>

i3
<pre>SIGCHLD, waitpid() = 0 at /build/source/build/i3test.pm line 973, &lt;$ipc_child&gt; line 284.
ok 6 - tick nonce received
not ok 7 - Received 1 workspace::init event

#   Failed test &#x27;Received 1 workspace::init event&#x27;
#   at /build/source/testcases/t/533-randr15.t line 140.
#          got: &#x27;0&#x27;
#     expected: &#x27;1&#x27;
not ok 8 - Workspace initialized in up2414q

#   Failed test &#x27;Workspace initialized in up2414q&#x27;
#   at /build/source/testcases/t/533-randr15.t line 141.
#          got: undef
#     expected: &#x27;up2414q&#x27;
SIGCHLD, waitpid() = 0 at /build/source/build/i3test.pm line 973, &lt;$ipc_child&gt; line 284.
ok 9 - outputs are __i3, default and up2414q
Exiting i3 cleanly...
1..9

===== End of test log =====</pre>

spacedrive
<pre>setting RPATH to: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
searching for dependencies of /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive/libavutil.so.59.39.100
    libva-drm.so.2 -&gt; found: /nix/store/19ird1a31plmgjhppsqww9xs8z4wzlqr-libva-2.23.0/lib
    libva.so.2 -&gt; found: /nix/store/19ird1a31plmgjhppsqww9xs8z4wzlqr-libva-2.23.0/lib
setting RPATH to: /nix/store/19ird1a31plmgjhppsqww9xs8z4wzlqr-libva-2.23.0/lib
searching for dependencies of /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive/libavcodec.so.61.19.100
    libswresample.so.5 -&gt; found: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
    libavutil.so.59 -&gt; found: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
    libva.so.2 -&gt; found: /nix/store/19ird1a31plmgjhppsqww9xs8z4wzlqr-libva-2.23.0/lib
setting RPATH to: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive:/nix/store/19ird1a31plmgjhppsqww9xs8z4wzlqr-libva-2.23.0/lib
searching for dependencies of /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive/libswscale.so.8.3.100
    libavutil.so.59 -&gt; found: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
setting RPATH to: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
searching for dependencies of /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive/libswresample.so.5.3.100
    libavutil.so.59 -&gt; found: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
setting RPATH to: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxdo.so.3 wanted by /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/bin/spacedrive
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>
