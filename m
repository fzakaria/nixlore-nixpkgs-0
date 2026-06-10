From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdotool: 3.20211022.1 -> 4.20260303.1 and adopt package
Date: Wed, 10 Jun 2026 14:48:53 +0000
Message-ID: <530193.c4671495905@nixpkgs.nixlore.dev>
In-Reply-To: <530193@nixpkgs.nixlore.dev>
References: <530193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530193#issuecomment-4671495905
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530193`
Commit: `6cf680a8f193c24e49cf8d7050f6cb1edc02a159`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- spacedrive

  :white_check_mark: 83 packages built:

- alfis
- autotiling
- backintime (backintime-qt)
- cinnamon-screensaver
- clipmenu
- emote
- espanso
- fff
- flashfocus
- fontpreview
- giph
- git-credential-manager
- goose-cli
- herbstluftwm
- i3
- i3-balance-workspace
- i3-layout-manager
- i3-resurrect
- i3-swallow
- i3-wk-switch
- i3a
- i3altlayout
- jumpapp
- keepass
- keepmenu
- keeweb
- keynav
- kitti3
- kodiPackages.steam-launcher
- libinput-gestures
- mouser
- murmure
- nwg-displays
- nwg-panel
- nwg-wrapper
- pass
- pass-wayland
- passExtensions.pass-audit
- passExtensions.pass-import
- passff-host
- polybarFull
- powerline (python313Packages.powerline)
- python313Packages.bundlewrap-pass
- python313Packages.dragonfly
- python313Packages.i3ipc
- python313Packages.keyring-pass
- python313Packages.py3status
- python314Packages.bundlewrap-pass
- python314Packages.dragonfly
- python314Packages.i3ipc
- python314Packages.keyring-pass
- python314Packages.powerline
- python314Packages.py3status
- qtpass
- raiseorlaunch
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
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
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
- xkb-switch-i3

---

spacedrive
<pre>searching for dependencies of /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive/libavutil.so.59.39.100
    libva-drm.so.2 -&gt; found: /nix/store/19ird1a31plmgjhppsqww9xs8z4wzlqr-libva-2.23.0/lib
    libva.so.2 -&gt; found: /nix/store/19ird1a31plmgjhppsqww9xs8z4wzlqr-libva-2.23.0/lib
setting RPATH to: /nix/store/19ird1a31plmgjhppsqww9xs8z4wzlqr-libva-2.23.0/lib
searching for dependencies of /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive/libonnxruntime_providers_shared.so
searching for dependencies of /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive/libavdevice.so.61.3.100
    libavformat.so.61 -&gt; found: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
    libavutil.so.59 -&gt; found: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
setting RPATH to: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
searching for dependencies of /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive/libswscale.so.8.3.100
    libavutil.so.59 -&gt; found: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
setting RPATH to: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
searching for dependencies of /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive/libheif.so.1.19.5
    libavcodec.so.61 -&gt; found: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
    libavutil.so.59 -&gt; found: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
setting RPATH to: /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/lib/Spacedrive
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxdo.so.3 wanted by /nix/store/ghvyxk2kx2xb1j4nbkm1p2gj49gfax4a-spacedrive-0.4.3/bin/spacedrive
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>
