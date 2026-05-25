From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: 0.8.2 -> 0.8.3
Date: Mon, 25 May 2026 09:22:35 +0000
Message-ID: <523863.c4533125791@nixpkgs.nixlore.dev>
In-Reply-To: <523863@nixpkgs.nixlore.dev>
References: <523863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523863#issuecomment-4533125791
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523863`
Commit: `d475d2ef1b9f6f7dce32439d93a87d699715da22`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- chatty

  :x: 4 packages failed to build:

- bottles
- lutris
- lutris-free
- recordbox

  :white_check_mark: 109 packages built:

- akira-unstable
- amberol
- appstream-glib
- apx-gui
- audio-sharing
- authenticator
- bada-bib
- bella
- bottles-unwrapped
- calls
- cavalier
- celluloid
- cheese
- collector
- conjure
- coulr
- cozy
- cpupower-gui
- curtail
- daikhan
- design
- dippi
- drawing
- dynamic-wallpaper
- eartag
- exercise-timer
- eyedropper
- field-monitor
- flowtime
- footage
- fractal
- fragments
- germinal
- gnome-decoder
- gnome-extension-manager
- gnome-firmware
- gnome-frog
- gnome-klotski
- gnome-multi-writer
- gnome-music
- gnome-network-displays
- gnome-obfuscate
- gnome-podcasts
- gnome-screenshot
- gnome-secrets
- gnome-solanum
- gnome-tour
- goodvibes
- halftone
- ibus-engines.hangul
- iotas
- junction
- kooha
- livecaptions
- livi
- lollypop
- lutris-unwrapped
- lxi-tools-gui
- manga-cli
- mediawriter
- mission-center
- mopidy-argos
- mousai
- nucleus
- overskride
- oversteer
- paleta
- parlatype
- passes
- peek
- pigment
- piper
- pithos
- poliedros
- portfolio-filemanager
- recapp
- resources
- rewaita
- rnote
- schemes
- setzer
- snoop
- spedread
- speedtest
- spot
- srain
- stockpile
- swaysettings
- tailor-gui
- tangram
- teleprompter
- transmission-remote-gtk
- tuhi
- typewriter
- vaults
- warp
- webfont-bundler
- whatip
- wike
- wordbook
- xiphos
- yubioath-flutter
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_pdf_poppler
- zathuraPkgs.zathura_ps

---

recordbox
<pre>copying path &#x27;/nix/store/92xbpagjkq9aan4idbdnzfqlbih6aqhw-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/b8z01p5pis6msjb14yr3ndxnmzjk3cvn-fix-glycin-paths.patch&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/mv472023jib4ij8jkiqb4aldzbncpn8p-recordbox-0.10.4-vendor&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/xw7s2hjj78iwm8s3nbzkiyizkwwz9gis-glycin-loaders-2.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/92xbpagjkq9aan4idbdnzfqlbih6aqhw-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/recordbox-0.10.4-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
/nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux/setup: line 261: pushd: no other directory</pre>
