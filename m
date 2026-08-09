From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.easyprocess: enable tests
Date: Sun, 09 Aug 2026 18:37:07 +0000
Message-ID: <543657.c5233207590@nixpkgs.nixlore.dev>
In-Reply-To: <543657@nixpkgs.nixlore.dev>
References: <543657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543657#issuecomment-5233207590
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/fe59ce19dce823b608932cf3feb39e29fdaa0694) · 8d23338d41358a858b2fc32a95e1ead1c564475b → b91faa7a5aa1a6e7061ad0a3ff7aa6e8cdefe531

Expand this for a reproducible command.
```sh
npb --base 8d23338d41358a858b2fc32a95e1ead1c564475b --head 64885251510a3faac95c65888ec69b89fc4d9604 --patch 64885251510a3faac95c65888ec69b89fc4d9604...b91faa7a5aa1a6e7061ad0a3ff7aa6e8cdefe531 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 1 package
- `rimsort`

✅ → ✅ · 63 packages (62 unique)
- `autotiling`
- `castero`
- `cine`
- `datalab`
- `eyewitness`
- `flashfocus`
- `hydrus`
- `i3-balance-workspace`
- `i3-resurrect`
- `i3-swallow`
- `i3-wk-switch`
- `i3a`
- `i3altlayout`
- `jellyfin-mpv-shim`
- `kitti3`
- `klipperscreen`
- `ledfx`
- `normcap`
- `nwg-displays`
- `nwg-panel`
- `nwg-wrapper`
- `owocr`
- `plex-mpv-shim`
- `powerline` = `python314Packages.powerline`
- `python313Packages.datalab-platform`
- `python313Packages.easyprocess`
- `python313Packages.entrypoint2`
- `python313Packages.i3ipc`
- `python313Packages.mpv`
- `python313Packages.mss`
- `python313Packages.nocturne`
- `python313Packages.nodriver`
- `python313Packages.powerline`
- `python313Packages.py3status`
- `python313Packages.pyscreenshot`
- `python313Packages.pytest-xvfb`
- `python313Packages.pyunpack`
- `python313Packages.pyvirtualdisplay`
- `python313Packages.qtile-bonsai`
- `python313Packages.vncdotool`
- `python314Packages.datalab-platform`
- `python314Packages.easyprocess`
- `python314Packages.entrypoint2`
- `python314Packages.i3ipc`
- `python314Packages.mpv`
- `python314Packages.mss`
- `python314Packages.nocturne`
- `python314Packages.nodriver`
- `python314Packages.py3status`
- `python314Packages.pyscreenshot`
- `python314Packages.pytest-xvfb`
- `python314Packages.pyunpack`
- `python314Packages.pyvirtualdisplay`
- `python314Packages.qtile-bonsai`
- `python314Packages.vncdotool`
- `raiseorlaunch`
- `scantpaper`
- `sway-assign-cgroups`
- `sway-contrib.inactive-windows-transparency`
- `tests.config-nix-unit`
- `vncdotool`
- `yubioath-flutter`

### `aarch64-linux`

✅ → ✅ · 63 packages (62 unique)
- `autotiling`
- `castero`
- `cine`
- `datalab`
- `eyewitness`
- `flashfocus`
- `hydrus`
- `i3-balance-workspace`
- `i3-resurrect`
- `i3-swallow`
- `i3-wk-switch`
- `i3a`
- `i3altlayout`
- `jellyfin-mpv-shim`
- `kitti3`
- `klipperscreen`
- `ledfx`
- `normcap`
- `nwg-displays`
- `nwg-panel`
- `nwg-wrapper`
- `owocr`
- `plex-mpv-shim`
- `powerline` = `python314Packages.powerline`
- `python313Packages.datalab-platform`
- `python313Packages.easyprocess`
- `python313Packages.entrypoint2`
- `python313Packages.i3ipc`
- `python313Packages.mpv`
- `python313Packages.mss`
- `python313Packages.nocturne`
- `python313Packages.nodriver`
- `python313Packages.powerline`
- `python313Packages.py3status`
- `python313Packages.pyscreenshot`
- `python313Packages.pytest-xvfb`
- `python313Packages.pyunpack`
- `python313Packages.pyvirtualdisplay`
- `python313Packages.qtile-bonsai`
- `python313Packages.vncdotool`
- `python314Packages.datalab-platform`
- `python314Packages.easyprocess`
- `python314Packages.entrypoint2`
- `python314Packages.i3ipc`
- `python314Packages.mpv`
- `python314Packages.mss`
- `python314Packages.nocturne`
- `python314Packages.nodriver`
- `python314Packages.py3status`
- `python314Packages.pyscreenshot`
- `python314Packages.pytest-xvfb`
- `python314Packages.pyunpack`
- `python314Packages.pyvirtualdisplay`
- `python314Packages.qtile-bonsai`
- `python314Packages.vncdotool`
- `raiseorlaunch`
- `scantpaper`
- `sway-assign-cgroups`
- `sway-contrib.inactive-windows-transparency`
- `tests.config-nix-unit`
- `vncdotool`
- `yubioath-flutter`

### `aarch64-darwin`

❌ → ❌ · 1 package
- `tests.config-nix-unit`

✅ → ✅ · 8 packages
- `python313Packages.easyprocess`
- `python313Packages.entrypoint2`
- `python313Packages.pyscreenshot`
- `python313Packages.pyunpack`
- `python314Packages.easyprocess`
- `python314Packages.entrypoint2`
- `python314Packages.pyscreenshot`
- `python314Packages.pyunpack`
