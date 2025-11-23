From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {bitmap,editres,fonttosfnt,iceauth,oclock,setxkbmap}: refactor & move to pkgs/by-name from xorg namespace
Date: Sun, 23 Nov 2025 13:09:23 +0000
Message-ID: <464137.c3567940734@nixpkgs.nixlore.dev>
In-Reply-To: <464137@nixpkgs.nixlore.dev>
References: <464137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464137#issuecomment-3567940734
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464137`
Commit: `977f3135dfa57dcef4dfd187eaabe350122a0b26`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- flashfocus
- flashfocus.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 108 packages built:

- android-studio (androidStudioPackages.stable)
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- autotiling
- autotiling.dist
- bitmap (xorg.bitmap)
- calamares
- calamares-nixos
- calamares.debug
- cherry
- clearlyU
- console-setup
- creep
- dina-font
- dina-font.bdf
- editres (xorg.editres)
- efont-unicode
- efont-unicode.bdf
- envypn-font
- espanso
- espanso-wayland
- fonttosfnt (xorg.fonttosfnt)
- gnome-control-center
- gnome-control-center.debug
- gohufont
- grub2 (grub2_light)
- grub2.debug (grub2_light.debug)
- grub2_efi
- grub2_efi.debug
- grub2_pvgrub_image
- grub2_pvhgrub_image
- grub2_xen
- grub2_xen_pvh
- grub2_xen_pvh.debug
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
- iceauth (xorg.iceauth)
- kitti3
- kitti3.dist
- lutris
- lutris-free
- lutris-unwrapped
- nwg-displays
- nwg-displays.dist
- nwg-panel
- nwg-panel.dist
- nwg-wrapper
- nwg-wrapper.dist
- oclock (xorg.oclock)
- os-prober
- phosh
- phosh-mobile-settings
- polybarFull
- powerline (python313Packages.powerline)
- powerline.dist (python313Packages.powerline.dist)
- python312Packages.i3ipc
- python312Packages.i3ipc.dist
- python312Packages.powerline
- python312Packages.powerline.dist
- python312Packages.py3status
- python312Packages.py3status.dist
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python313Packages.py3status
- python313Packages.py3status.dist
- raiseorlaunch
- raiseorlaunch.dist
- setxkbmap (xorg.setxkbmap)
- siji
- siji.bdf
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- tewi-font
- timeshift
- timeshift.man
- ucs-fonts
- ucs-fonts.bdf
- uni-vga
- uni-vga.bdf
- unifont
- uw-ttyp0
- woeusb
- woeusb-ng
- woeusb-ng.dist
- x2goserver
- xfce.xfce4-session
- xfce.xfce4-session.dev
- xkb-switch-i3
- xsm (xorg.xsm)
- zutty

---

Error logs: `x86_64-linux`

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
  - cffi&lt;2.0,&gt;=1.11 not satisfied by version 2.0.0</pre>

the flashfocus failure is veery likely unrelated
