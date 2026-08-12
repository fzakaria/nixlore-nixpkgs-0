From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libgsf: 1.14.55 -> 1.14.58
Date: Wed, 12 Aug 2026 23:10:55 +0000
Message-ID: <548392.c5273869426@nixpkgs.nixlore.dev>
In-Reply-To: <548392@nixpkgs.nixlore.dev>
References: <548392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548392#issuecomment-5273869426
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548392`
Commit: `72e4c581f9ea10b7a82dbf6e851d41f5fd291040`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- collision

  :white_check_mark: 144 packages built:

- abiword
- adapta-gtk-theme
- almanah
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- ayu-theme-gtk
- breeze-hacked-cursor-theme
- buzztrax
- capitaine-cursors
- catppuccin-cursors
- cheese
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clevis
- code-nautilus
- collabora-desktop
- collabora-online
- convertx
- coreboot-configurator
- cosmic-settings-daemon
- crackxls
- dblatexFull
- diagrams-as-code
- diffoscope
- disorderfs
- doodle
- dropbox-cli
- eiciel
- evolution
- evolution-ews
- evolutionWithPlugins
- file-roller
- fim
- find-billy
- fzf-preview
- gnome-commander
- gnome-control-center
- gnome-music
- gnome-photos
- gnome-terminal
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- gnumeric
- gnunet
- gnunet-messenger-cli
- goffice
- gotenberg
- grilo-plugins
- grisbi
- hackneyed
- hikounomizu
- inkscape
- inkscape-extensions.textext
- inkscape-with-extensions
- insync-nautilus
- iso-flags
- iso-flags-png-320x240
- k40-whisperer
- rep (kakounePlugins.rep)
- kdePackages.calligra
- libcdr
- libextractor
- libgnunetchat
- libgsf
- libmwaw
- libpst
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped)
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- libvisio
- libvisio2svg
- libwpd
- libwpd_08
- libwpg
- localsearch
- lomiri.lomiri-docviewer-app
- ltspice
- luksmeta
- lyra-cursors
- mate-panel-with-applets
- mate-utils
- material-cursors
- mojave-gtk-theme
- msitools
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nip2
- numix-cursor-theme
- numix-solarized-gtk-theme
- pantheon.file-roller-contract
- papers
- paperwork
- pdftowrite
- phosh
- phosh-mobile-settings
- plata-theme
- pop-gtk-theme
- python313Packages.diagrams
- python313Packages.osc-diagram
- python313Packages.paperwork-backend
- python313Packages.paperwork-shell
- recoll (python313Packages.recoll)
- python314Packages.diagrams
- python314Packages.osc-diagram
- python314Packages.paperwork-backend
- python314Packages.paperwork-shell
- python314Packages.recoll
- recoll-nox
- scribus
- sla2pdf
- taler-challenger
- taler-exchange
- taler-mdb
- taler-merchant
- taler-sync
- taler-twister
- tang
- themechanger
- totem
- tumbler
- unoconv
- vdrPlugins.xineliboutput
- vimix-cursors
- volantes-cursors
- wpa_supplicant_gui
- wv
- wv2

---

collision
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/n5741569hlz92d3b8zfssc269y9hs0mb-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Dependencies are satisfied
Building: gi-crystal
Error target gi-crystal failed to compile:
impure path `/homeless-shelter/.cache/crystal/nix-store-l956iwwi7s97qgma2aqp37gszwav9743-crystal-1.19.1-lib-crystal-ecr-process.cr/macro_run&#x27; used in link
collect2: error: ld returned 1 exit status
Error: execution of command failed with exit status 1: gcc &quot;${@}&quot; -o /homeless-shelter/.cache/crystal/nix-store-l956iwwi7s97qgma2aqp37gszwav9743-crystal-1.19.1-lib-crystal-ecr-process.cr/macro_run  -rdynamic -L/nix/store/58h8yh31132f568wi02c4p8d445r735f-boehm-gc-8.2.12/lib -L/nix/store/4d6ayywqqp5279ll7iaya5k5z5f2c5k2-pcre2-10.46/lib -L/nix/store/d5xr3igsh2bwlyzrah6hahdzzd9mrgc3-libevent-2.1.13/lib -L/nix/store/06ma38mqixkcpf02gjzkisf6q5ylss6s-libyaml-0.2.5/lib -L/nix/store/483x61iy35irm4wr2b7dwzihljhp6da2-zlib-1.3.2/lib -L/nix/store/dnfwy8l44xfyzlhlwq9qsw45ds2w07pw-libxml2-2.15.3/lib -L/nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib -L/nix/store/58h8yh31132f568wi02c4p8d445r735f-boehm-gc-8.2.12/lib -lgc -lpthread -ldl -lpthread -lpthread -ldl
</pre>
