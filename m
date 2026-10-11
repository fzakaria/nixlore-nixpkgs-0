From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphicsmagick: 1.3.48 -> 1.3.49
Date: Sun, 11 Oct 2026 15:59:40 +0000
Message-ID: <572169.c6110881745@nixpkgs.nixlore.dev>
In-Reply-To: <572169@nixpkgs.nixlore.dev>
References: <572169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572169#issuecomment-6110881745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572169`
Commit: `4d95472a7956bd5bcfaa63755b8cf05fecf36026`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- photoview

  ✅ 162 packages built:

- asciidoctor-with-extensions
- arc-theme
- ansel
- breeze-hacked-cursor-theme
- capitaine-cursors
- auto-multiple-choice
- asciidoc-full
- clevis
- arx-libertatis
- asciidoc-full-with-plugins
- dblatexFull
- darktable
- diagrams-as-code
- catppuccin-cursors
- eduke32
- fastlane
- fileshelter
- fim
- find-billy
- gama
- dosbox
- disorderfs
- gimp-with-plugins
- gimp2-with-plugins
- gimp2Plugins.gmic
- gimpPlugins.gmic
- gdlauncher-carbon
- gmic
- gmic-qt
- gnudatalanguage
- graphicsmagick
- graphicsmagick-imagemagick-compat
- graphicsmagick_q16
- greenlight
- hackneyed
- herwig
- hikounomizu
- inkscape
- inkscape-extensions.textext
- inkscape-with-extensions
- iso-flags
- iso-flags-png-320x240
- adapta-gtk-theme
- k40-whisperer
- gitlab
- gitlab-ee
- keen4
- lmstudio-bionic
- luksmeta
- lyra-cursors
- mate-panel-with-applets
- mate-utils
- material-cursors
- megapixels
- minc_widgets
- numix-cursor-theme
- octave
- octave-kernel.launcher
- lms
- octaveFull
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.datatypes
- cinnamon-screensaver
- octavePackages.arduino
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.divand
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.ocl
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.zeromq
- octavePackages.dicom
- open-watcom-v2
- rep (kakounePlugins.rep)
- open-watcom-v2-full
- open-watcom-v2-unwrapped
- open-watcom-v2-full-unwrapped
- octavePackages.mapping
- photoflare
- openems
- offpunk
- pdftowrite
- jupyter-all
- python313Packages.diagrams
- photoqt
- python314Packages.diagrams
- python314Packages.osc-diagram
- python314Packages.python-csxcad
- python313Packages.osc-diagram
- python313Packages.python-csxcad
- redmine
- photoprism
- rubyPackages.jekyll-favicon (rubyPackages_3_4.jekyll-favicon)
- rubyPackages.mini_magick (rubyPackages_3_4.mini_magick)
- rubyPackages_3_3.jekyll-favicon
- rubyPackages_3_3.mini_magick
- rubyPackages_4_0.jekyll-favicon
- rubyPackages_4_0.mini_magick
- scribus
- sla2pdf
- tang
- tcl8Packages.tclmagick
- thepeg
- timg
- vdrPlugins.nopacity
- vdrPlugins.text2skin
- vimix-cursors
- volantes-cursors
- python313Packages.rivet
- wpa_supplicant_gui
- vpv
- wt (wt4)
- xastir
- rivet (python314Packages.rivet)
- xcode-install
- sure
- convertx
- bottles

---

photoview
<pre>vendor/github.com/strukturag/libheif/go/heif/heif.go:640:78: cannot use uint32(chroma) (value of type uint32) as _Ctype_heif_chroma value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:661:53: cannot use uint32(colorspace) (value of type uint32) as _Ctype_heif_colorspace value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:661:73: cannot use uint32(chroma) (value of type uint32) as _Ctype_heif_chroma value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:684:45: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:690:46: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:696:54: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:702:60: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:1090:47: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:1090:47: too many errors
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
# github.com/mattn/go-sqlite3
sqlite3-binding.c: In function &#x27;sqlite3ShadowTableName&#x27;:
sqlite3-binding.c:123133:9: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
123133 |   zTail = strrchr(zName, &#x27;_&#x27;);
       |         ^
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set</pre>
