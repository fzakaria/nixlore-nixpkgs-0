From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-xlib: rename from xlib
Date: Sun, 21 Jun 2026 23:45:48 +0000
Message-ID: <534038.c4763662199@nixpkgs.nixlore.dev>
In-Reply-To: <534038@nixpkgs.nixlore.dev>
References: <534038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534038#issuecomment-4763662199
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534038`
Commit: `efd93a264038013829671f7c96c9b2e25a1a8f2c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- herbstluftwm
- tribler

  :white_check_mark: 111 packages built:

- activitywatch
- adl
- autokey
- autotiling
- aw-watcher-afk
- aw-watcher-window
- bitwarden-menu
- caffeine-ng
- ctpv
- discover-overlay
- dockbarx
- faugus-launcher
- flashfocus
- game-rs
- gscreenshot
- gwe
- handheld-daemon
- heroic
- heroic-unwrapped
- hushboard
- i3-balance-workspace
- i3-resurrect
- i3-swallow
- i3-wk-switch
- i3a
- i3altlayout
- jellyfin-mpv-shim
- joystickwake
- kazam
- keepmenu
- keyd
- kitti3
- ledfx
- solaar (logitech-udev-rules)
- miniplayer
- napari
- nero-umu
- nwg-displays
- nwg-panel
- nwg-wrapper
- openfreebuds
- owocr
- plasma-hud
- plex-mpv-shim
- plover (plover_5, python313Packages.plover, python313Packages.plover_5)
- plover_4 (python313Packages.plover_4)
- pokete
- powerline (python313Packages.powerline)
- python313Packages.dragonfly
- python313Packages.ewmh
- python313Packages.ewmhlib
- python313Packages.i3ipc
- python313Packages.lerobot
- python313Packages.mouseinfo
- python313Packages.napari
- python313Packages.plover-combo
- python313Packages.plover-dict-commands
- python313Packages.plover-lapwing-aio
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python313Packages.py3status
- python313Packages.pyautogui
- python313Packages.pymonctl
- python313Packages.pynput
- python313Packages.pynputfix
- python313Packages.pyscreeze
- python313Packages.pystray
- python313Packages.python-xlib
- python313Packages.pywinbox
- python313Packages.pywinctl
- ueberzug (python313Packages.ueberzug)
- python314Packages.dragonfly
- python314Packages.ewmh
- python314Packages.ewmhlib
- python314Packages.i3ipc
- python314Packages.mouseinfo
- python314Packages.napari
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-combo
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
- python314Packages.plover_4
- python314Packages.powerline
- python314Packages.py3status
- python314Packages.pyautogui
- python314Packages.pymonctl
- python314Packages.pynput
- python314Packages.pynputfix
- python314Packages.pyscreeze
- python314Packages.pystray
- python314Packages.python-xlib
- python314Packages.pywinbox
- python314Packages.pywinctl
- python314Packages.ueberzug
- raiseorlaunch
- remarkable-mouse
- safeeyes
- streamdeck-ui
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- umu-launcher
- umu-launcher-unwrapped
- xfce4-dockbarx-plugin
- xkeysnail
- xpaste

---

herbstluftwm
<pre>Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /.cache/fontconfig
/build/herbstluftwm-0.9.5/src/xconnection.cpp: 228: compositing manager = 0
=========================== short test summary info ============================
FAILED ../tests/test_herbstclient.py::test_herbstclient_recognizes_hlwm_not_running[True---wait-sigterm] - subprocess.TimeoutExpired: Command &#x27;[&#x27;/build/herbstluftwm-0.9.5/build/herbs...
ERROR ../tests/test_clients.py::test_parent_frame_attribute_one_split - Exception: calling [&#x27;echo&#x27;, &#x27;ping before shutdown&#x27;] took too long but hlwm ...
===== 1 failed, 2146 passed, 205 deselected, 1 error in 885.95s (0:14:45) ======</pre>
