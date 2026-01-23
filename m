From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.inkex: Fix schematron tests
Date: Fri, 23 Jan 2026 18:13:57 +0000
Message-ID: <483120.c3791614359@nixpkgs.nixlore.dev>
In-Reply-To: <483120@nixpkgs.nixlore.dev>
References: <483120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483120#issuecomment-3791614359
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483120`
Commit: `4040e65277c96d7182256a8ffdbc8f0966fa500a`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- inkscape-extensions.inkstitch
- python313Packages.osc-diagram
- python313Packages.osc-diagram.dist
- python314Packages.osc-diagram
- python314Packages.osc-diagram.dist

  :white_check_mark: 133 packages built:

- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- ayu-theme-gtk
- breeze-hacked-cursor-theme
- capitaine-cursors
- catppuccin-cursors
- catppuccin-cursors.frappeBlue
- catppuccin-cursors.frappeDark
- catppuccin-cursors.frappeFlamingo
- catppuccin-cursors.frappeGreen
- catppuccin-cursors.frappeLavender
- catppuccin-cursors.frappeLight
- catppuccin-cursors.frappeMaroon
- catppuccin-cursors.frappeMauve
- catppuccin-cursors.frappePeach
- catppuccin-cursors.frappePink
- catppuccin-cursors.frappeRed
- catppuccin-cursors.frappeRosewater
- catppuccin-cursors.frappeSapphire
- catppuccin-cursors.frappeSky
- catppuccin-cursors.frappeTeal
- catppuccin-cursors.frappeYellow
- catppuccin-cursors.latteBlue
- catppuccin-cursors.latteDark
- catppuccin-cursors.latteFlamingo
- catppuccin-cursors.latteGreen
- catppuccin-cursors.latteLavender
- catppuccin-cursors.latteLight
- catppuccin-cursors.latteMaroon
- catppuccin-cursors.latteMauve
- catppuccin-cursors.lattePeach
- catppuccin-cursors.lattePink
- catppuccin-cursors.latteRed
- catppuccin-cursors.latteRosewater
- catppuccin-cursors.latteSapphire
- catppuccin-cursors.latteSky
- catppuccin-cursors.latteTeal
- catppuccin-cursors.latteYellow
- catppuccin-cursors.macchiatoBlue
- catppuccin-cursors.macchiatoDark
- catppuccin-cursors.macchiatoFlamingo
- catppuccin-cursors.macchiatoGreen
- catppuccin-cursors.macchiatoLavender
- catppuccin-cursors.macchiatoLight
- catppuccin-cursors.macchiatoMaroon
- catppuccin-cursors.macchiatoMauve
- catppuccin-cursors.macchiatoPeach
- catppuccin-cursors.macchiatoPink
- catppuccin-cursors.macchiatoRed
- catppuccin-cursors.macchiatoRosewater
- catppuccin-cursors.macchiatoSapphire
- catppuccin-cursors.macchiatoSky
- catppuccin-cursors.macchiatoTeal
- catppuccin-cursors.macchiatoYellow
- catppuccin-cursors.mochaBlue
- catppuccin-cursors.mochaDark
- catppuccin-cursors.mochaFlamingo
- catppuccin-cursors.mochaGreen
- catppuccin-cursors.mochaLavender
- catppuccin-cursors.mochaLight
- catppuccin-cursors.mochaMaroon
- catppuccin-cursors.mochaMauve
- catppuccin-cursors.mochaPeach
- catppuccin-cursors.mochaPink
- catppuccin-cursors.mochaRed
- catppuccin-cursors.mochaRosewater
- catppuccin-cursors.mochaSapphire
- catppuccin-cursors.mochaSky
- catppuccin-cursors.mochaTeal
- catppuccin-cursors.mochaYellow
- cinnamon-screensaver
- clevis
- clevis.man
- coreboot-configurator
- cosmic-settings-daemon
- dblatexFull
- diagrams-as-code
- diagrams-as-code.dist
- disorderfs
- fim
- find-billy
- hackneyed
- hikounomizu
- inkscape
- inkscape-extensions.applytransforms
- inkscape-extensions.silhouette
- inkscape-extensions.silhouette.dist
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- inkscape-with-extensions
- inkscape-with-extensions.man
- inkscape.man
- iso-flags
- iso-flags-png-320x240
- k40-whisperer
- kakounePlugins.rep
- luksmeta
- lyra-cursors
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-utils
- mate.mate-utils.man
- material-cursors
- mojave-gtk-theme
- nixpkgs-manual
- numix-cursor-theme
- numix-solarized-gtk-theme
- pdftowrite
- pdftowrite.dist
- plata-theme
- pop-gtk-theme
- python313Packages.diagrams
- python313Packages.diagrams.dist
- python313Packages.inkex
- python313Packages.inkex.dist
- svg2tikz (python313Packages.svg2tikz)
- svg2tikz.dist (python313Packages.svg2tikz.dist)
- python314Packages.diagrams
- python314Packages.diagrams.dist
- python314Packages.inkex
- python314Packages.inkex.dist
- python314Packages.svg2tikz
- python314Packages.svg2tikz.dist
- tang
- tang.man
- vimix-cursors
- volantes-cursors
- wpa_supplicant_gui

----

those `python3Packages.osc-diagram` failures exist on master. so looks like a clean change once `inkscape-extensions.inkstitch` is fixed.
