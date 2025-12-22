From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblqr1: fix build on darwin
Date: Mon, 22 Dec 2025 18:06:30 +0000
Message-ID: <473298.c3683257256@nixpkgs.nixlore.dev>
In-Reply-To: <473298@nixpkgs.nixlore.dev>
References: <473298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473298#issuecomment-3683257256
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473298`
Commit: [`605184768dd2605049b8e927449790ac2e1339c3`](https://github.com/NixOS/nixpkgs/commit/605184768dd2605049b8e927449790ac2e1339c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/605184768dd2605049b8e927449790ac2e1339c3..pull/473298/head))
Merge: [`3aa5f9e0083fb7a01ab37fdf60897499652c53eb`](https://github.com/NixOS/nixpkgs/commit/3aa5f9e0083fb7a01ab37fdf60897499652c53eb)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/20435211918

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 15 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- imagemagick6
- imagemagick6.dev
- imagemagick6.doc
- imagemagick6Big
- imagemagick6Big.dev
- imagemagick6Big.doc
- openshot-qt
- openshot-qt.dist
- qutebrowser-qt5
- qutebrowser-qt5.dist
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 496 packages failed to build:

- advi
- anvil-editor
- apkleaks
- apkleaks.dist
- asc-key-to-qr-code-gif
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- asymptote
- asymptote.doc
- asymptote.info
- asymptote.man
- asymptote.tex
- augustus
- auto-multiple-choice
- autotrace
- azpainter
- babeldoc
- babeldoc.dist
- ballerburg
- beamerpresenter (beamerpresenter-mupdf)
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- bitcoin-knots
- blahtexml
- blahtexml.doc
- bluesky-pds
- bluespec
- bluespec.doc
- browsr
- browsr.dist
- btc-rpc-explorer
- cadzinho
- caesura
- calibre-web
- calibre-web.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- cd-hit
- chatd
- conjure
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- dblatexFull
- ddd
- desktopToDarwinBundle
- diagrams-as-code
- diagrams-as-code.dist
- documenso
- dsview
- dune3d
- electrum
- electrum.dist
- element-desktop
- factoriolab
- faircamp
- fastfetch
- fastfetch.man
- fastqc
- fheroes2
- filen-desktop
- findimagedupes
- flameshot
- forge-mtg
- foxtrotgps
- froide-govplan
- froide-govplan.dist
- fusesoc
- fusesoc.dist
- gcs
- gimp2 (gimp2Plugins.gimp)
- gimp2-with-plugins
- gimp2-with-plugins.man
- gimp2.dev (gimp2Plugins.gimp.dev)
- gimp2.man (gimp2Plugins.gimp.man)
- gimp2Plugins.bimp
- gimp2Plugins.farbfeld
- gimp2Plugins.fourier
- gimp2Plugins.gimplensfun
- gimp2Plugins.gmic
- gimp2Plugins.lightning
- gimp2Plugins.lqrPlugin
- gimp2Plugins.texturize
- gimp2Plugins.waveletSharpen
- git-cola
- git-cola.dist
- gitify
- glasgow
- glasgow.dist
- gogui
- gopro
- gpscorrelate
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- gramps
- gramps.dist
- grandorgue
- gtkwave
- gzdoom
- hackneyed
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- healthchecks
- hikounomizu
- hmcl
- honey-home
- imaginary
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- imgproxy
- inkscape
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- inkscape-with-extensions
- inkscape-with-extensions.man
- inkscape.man
- invoice2data
- invoice2data.dist
- jadx
- jetuml
- julius
- jupyter-all
- k40-whisperer
- kabeljau
- kagen
- rep (kakounePlugins.rep)
- kaminpar
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- kuro
- lanraragi
- lemmy-ui
- libpst
- librechat
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- librum
- libsForQt5.libopenshot (plasma5Packages.libopenshot)
- libwmf
- libwmf.dev
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-unstable-with-fonts.man
- lilypond-unstable.man
- lilypond-with-fonts
- lilypond-with-fonts.man
- lilypond.man
- llpp
- logisim
- logisim-evolution
- lua51Packages.image-nvim
- luaPackages.image-nvim (lua52Packages.image-nvim)
- lua53Packages.image-nvim
- lua54Packages.image-nvim
- luajitPackages.image-nvim
- luajitPackages.magick
- lue
- lue.dist
- lyra-cursors
- manga-cli
- mars-mips
- mcomix
- mcomix.dist
- mcy
- mediainfo-gui
- meld
- minizincide
- mobilizon
- movim
- mupdf
- mupdf.bin
- mupdf.dev
- mupdf.doc
- mupdf.man
- ne
- netbeans
- netgen (python313Packages.netgen-mesher)
- netlify-cli
- nip2
- nixos-icons
- noteshrink
- noteshrink.dist
- noto-fonts-color-emoji
- numix-cursor-theme
- nuweb
- ocamlPackages.plotkicadsch
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- opcua-client-gui
- opcua-client-gui.dist
- opencloud
- openroad
- opensupaplex
- paperless-ngx
- paperless-ngx.dist
- pdf2odt
- pdfarranger
- pdfarranger.dist
- pdfmixtool
- perlPackages.BarcodeZBar (perl5Packages.BarcodeZBar)
- perlPackages.BarcodeZBar.devdoc (perl5Packages.BarcodeZBar.devdoc)
- perlPackages.PerlMagick (perl5Packages.PerlMagick)
- perlPackages.PerlMagick.devdoc (perl5Packages.PerlMagick.devdoc)
- perlPackages.LaTeXML (perl5Packages.LaTeXML)
- perlPackages.LaTeXML.tex (perl5Packages.LaTeXML.tex)
- phash
- phira-free
- php82Extensions.imagick
- php83Extensions.imagick
- phpExtensions.imagick (php84Extensions.imagick)
- plakativ
- plakativ.dist
- pleroma
- pop-hp-wallpapers
- pop-wallpapers
- porn-vault
- pqiv
- previewqt
- psitransfer
- pstoedit
- pstoedit.dev
- pulseview
- python313Packages.aiounifi
- python313Packages.aiounifi.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.devolo-plc-api
- python313Packages.devolo-plc-api.dist
- python313Packages.diagrams
- python313Packages.diagrams.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.edalize
- python313Packages.edalize.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.matplotlib-sixel
- python313Packages.matplotlib-sixel.dist
- python313Packages.osc-diagram
- python313Packages.osc-diagram.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.py-pdf-parser
- python313Packages.py-pdf-parser.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.python-zbar
- python313Packages.python-zbar.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- pywal (python313Packages.pywal)
- pywal.dist (python313Packages.pywal.dist)
- python313Packages.pyzbar
- python313Packages.pyzbar.dist
- python313Packages.scooby
- python313Packages.scooby.dist
- python313Packages.segno
- python313Packages.segno.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist
- python313Packages.wagtail.dist
- python313Packages.wand
- python313Packages.wand.dist
- python313Packages.willow
- python313Packages.willow.dist
- yosys (python313Packages.yosys)
- python314Packages.aiounifi
- python314Packages.aiounifi.dist
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
- python314Packages.argos-translate-files
- python314Packages.argos-translate-files.dist
- python314Packages.cardimpose
- python314Packages.cardimpose.dist
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.devolo-plc-api
- python314Packages.devolo-plc-api.dist
- python314Packages.diagrams
- python314Packages.diagrams.dist
- python314Packages.edalize
- python314Packages.edalize.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.jianpu-ly
- python314Packages.jianpu-ly.dist
- python314Packages.libretranslate
- python314Packages.libretranslate.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.matplotlib-sixel
- python314Packages.matplotlib-sixel.dist
- python314Packages.netgen-mesher
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.osc-diagram
- python314Packages.osc-diagram.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.py-pdf-parser
- python314Packages.py-pdf-parser.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymupdf
- python314Packages.pymupdf.dist
- python314Packages.pymupdf4llm
- python314Packages.pymupdf4llm.dist
- python314Packages.python-zbar
- python314Packages.python-zbar.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- python314Packages.pyvips
- python314Packages.pyvips.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.pywal
- python314Packages.pywal.dist
- python314Packages.pyzbar
- python314Packages.pyzbar.dist
- python314Packages.scooby
- python314Packages.scooby.dist
- python314Packages.segno
- python314Packages.segno.dist
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-factories.dist
- python314Packages.wagtail-localize
- python314Packages.wagtail-localize.dist
- python314Packages.wagtail-modeladmin
- python314Packages.wagtail-modeladmin.dist
- python314Packages.wagtail.dist
- python314Packages.wand
- python314Packages.wand.dist
- python314Packages.willow
- python314Packages.willow.dist
- python314Packages.yosys
- pywal16
- pywal16.dist
- q2pro
- qalculate-gtk
- qr-backup
- quark-goldleaf
- qutebrowser
- qutebrowser.dist
- ranger
- ranger.dist
- remmina
- rubyPackages.rmagick (rubyPackages_3_3.rmagick)
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_4.rmagick
- rubyPackages_3_4.ruby-vips
- rubyPackages_3_5.rmagick
- rubyPackages_3_5.ruby-vips
- saga
- sby
- sgfutils
- sharkey
- shipwright
- signaturepdf
- silice
- sioyek
- skribilo
- smuview
- snapweb
- spatialite-gui
- supersonic
- switcheroo
- synfigstudio
- system76-wallpapers
- t-rec
- termpdfpy
- termpdfpy.dist
- terracotta
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- texpresso
- thonny
- thonny.dist
- timelapse-deflicker
- ttygif
- turtle
- turtle.dist
- twitter-color-emoji
- ueberzugpp
- urn-timer
- vanillara
- vanillatd
- vcs
- viking
- vimPlugins.image-nvim
- vips
- vips.bin
- vips.dev
- vips.man
- vipsdisp
- virt-manager
- volantes-cursors
- wallust
- weka
- whatsapp-emoji-font
- win2xcur
- win2xcur.dist
- windowmaker
- wv
- xarchiver
- xchm
- xemu
- xfig
- yazi
- yosys-bluespec
- yosys-ghdl
- yosys-synlig
- ytfzf
- yunfaavatar
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf
- zbar
- zbar.dev
- zbar.doc
- zbar.lib
- zbar.man

  :white_check_mark: 20 packages built:

- ariang
- autopsy
- bite
- blockhash
- ckan
- converseen
- dmtx-utils
- goattracker
- goattracker-stereo
- imagemagick
- imagemagick.dev
- imagemagick.doc
- imagemagickBig
- imagemagickBig.dev
- imagemagickBig.doc
- liblqr1
- liblqr1.dev
- lsix
- tests.pkg-config.defaultPkgConfigPackages.ImageMagick
- tests.pkg-config.defaultPkgConfigPackages.MagickWand

---

Error logs: `x86_64-darwin`

augustus
<pre>  &quot;_game_time_total_months&quot;, referenced from:
      _building_house_process_evolve_and_consume_goods in house_evolution.c.o
      _scenario_action_type_request_immediately_start_execute in action_types.c.o
      _scenario_condition_type_time_met in condition_types.c.o
  &quot;_game_time_total_years&quot;, referenced from:
      _city_festival_update in festival.c.o
  &quot;_game_time_year&quot;, referenced from:
      _city_labor_update in labor.c.o
      _city_message_post in message.c.o
      _city_message_next_problem_area_grid_offset in message.c.o
      _update_prosperity_explanation in ratings.c.o
      _city_ratings_update in ratings.c.o
      _city_victory_check in victory.c.o
      _tutorial_on_add_to_warehouse in tutorial.c.o
      ...
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/augustus.dir/build.make:13742: augustus.app/Contents/MacOS/augustus] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/augustus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

ballerburg
<pre>/nix/store/8zd6sdzan3prxdvgj8fmzsm2if34la4q-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/string.h:881:1: note: &#x27;strcpy&#x27; has been explicitly marked deprecated here
  881 | __deprecated_msg(&quot;use strlcpy&quot;)
      | ^
/nix/store/8zd6sdzan3prxdvgj8fmzsm2if34la4q-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/cdefs.h:218:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
/nix/build/nix-17911-2624415064/ballerburg/src/baller1.c:419:3: warning: expression result unused [-Wunused-value]
  419 |                 strcpy(s3, _(&quot;and upon hearing this, the people capitulated. )&quot;));
      |                 ^~~~~~
/nix/build/nix-17911-2624415064/ballerburg/src/baller1.c:428:3: warning: expression result unused [-Wunused-value]
  428 |                 strcpy(s3, _(&quot;  because of the hopeless situation. )&quot;));
      |                 ^~~~~~
/nix/build/nix-17911-2624415064/ballerburg/src/baller1.c:435:3: warning: expression result unused [-Wunused-value]
  435 |                 strcpy(s2, _(&quot;( The limit of maximum rounds has been reached.&quot;));
      |                 ^~~~~~
10 warnings and 5 errors generated.
make[2]: *** [src/CMakeFiles/ballerburg.dir/build.make:79: src/CMakeFiles/ballerburg.dir/baller1.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:218: src/CMakeFiles/ballerburg.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

bitcoin-knots
<pre>/nix/build/nix-17911-2624415065/bitcoin-29.2.knots20251110/src/serialize.h:230:34197: warning: null character ignored [-Wnull-character]
/nix/build/nix-17911-2624415065/bitcoin-29.2.knots20251110/src/serialize.h:230:34198: warning: null character ignored [-Wnull-character]
/nix/build/nix-17911-2624415065/bitcoin-29.2.knots20251110/src/serialize.h:230:34199: warning: null character ignored [-Wnull-character]
/nix/build/nix-17911-2624415065/bitcoin-29.2.knots20251110/src/serialize.h:6:2: error: unterminated conditional directive
    6 | #ifndef BITCOIN_SERIALIZE_H
      |  ^
In file included from /nix/build/nix-17911-2624415065/bitcoin-29.2.knots20251110/src/hash.cpp:5:
/nix/build/nix-17911-2624415065/bitcoin-29.2.knots20251110/src/hash.h:143:11: error: no member named &#x27;Serialize&#x27; in the global namespace
  143 |         ::Serialize(*this, obj);
      |           ^~~~~~~~~
/nix/build/nix-17911-2624415065/bitcoin-29.2.knots20251110/src/hash.h:177:11: error: no member named &#x27;Unserialize&#x27; in the global namespace
  177 |         ::Unserialize(*this, obj);
      |           ^~~~~~~~~~~
/nix/build/nix-17911-2624415065/bitcoin-29.2.knots20251110/src/hash.h:201:11: error: no member named &#x27;Serialize&#x27; in the global namespace
  201 |         ::Serialize(*this, obj);
      |           ^~~~~~~~~
34197 warnings and 4 errors generated.
make[2]: *** [src/CMakeFiles/bitcoin_consensus.dir/build.make:121: src/CMakeFiles/bitcoin_consensus.dir/hash.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:836: src/CMakeFiles/bitcoin_consensus.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

caesura
<pre>   Compiling regex v1.12.2
   Compiling more-di-macros v3.1.0
   Compiling lofty_attr v0.11.1
   Compiling unit-prefix v0.5.1
   Compiling spin v0.9.8
   Compiling utf8-width v0.1.7
   Compiling data-encoding v2.9.0
   Compiling html-escape v0.2.13
   Compiling lofty v0.22.4
   Compiling more-di v3.1.0
   Compiling indicatif v0.18.1
   Compiling gazelle_api v0.9.0
   Compiling flat_db v0.3.0
error: failed to run custom build command for `caesura v0.26.0 (/nix/build/nix-17911-2624415068/source)`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-17911-2624415068/source/target/release/build/caesura-efa0884ba27d7b12/build-script-build` (exit status: 126)
  --- stderr
  /nix/build/nix-17911-2624415068/source/target/release/build/caesura-efa0884ba27d7b12/build-script-build: /nix/build/nix-17911-2624415068/source/target/release/build/caesura-efa0884ba27d7b12/build-script-build: cannot execute binary file
warning: build failed, waiting for other jobs to finish...</pre>

fastfetch
<pre>      |                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-17911-2624415076/source/src/fastfetch.c:197:72: error: use of undeclared identifier &#x27;FASTFETCH_DATATEXT_JSON_HELP&#x27;
  197 |     yyjson_doc* doc = yyjson_read(FASTFETCH_DATATEXT_JSON_HELP, strlen(FASTFETCH_DATATEXT_JSON_HELP), YYJSON_READ_NOFLAG);
      |                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-17911-2624415076/source/src/fastfetch.c:253:61: error: use of undeclared identifier &#x27;FASTFETCH_DATATEXT_STRUCTURE&#x27;
  253 |                             printf(&quot;%10s: %s\n&quot;, &quot;Default&quot;, FASTFETCH_DATATEXT_STRUCTURE);
      |                                                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-17911-2624415076/source/src/fastfetch.c:595:14: error: use of undeclared identifier &#x27;FASTFETCH_DATATEXT_JSON_HELP&#x27;
  595 |         puts(FASTFETCH_DATATEXT_JSON_HELP);
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-17911-2624415076/source/src/fastfetch.c:612:18: error: use of undeclared identifier &#x27;FASTFETCH_DATATEXT_STRUCTURE&#x27;
  612 |             puts(FASTFETCH_DATATEXT_STRUCTURE);
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-17911-2624415076/source/src/fastfetch.c:777:47: error: use of undeclared identifier &#x27;FASTFETCH_DATATEXT_STRUCTURE&#x27;
  777 |             ffStrbufAppendS(&amp;data-&gt;structure, FASTFETCH_DATATEXT_STRUCTURE); // Cannot use `ffStrbufSetStatic` here because we will modify the string
      |                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
21989 warnings and 8 errors generated.
make[2]: *** [CMakeFiles/fastfetch.dir/build.make:79: CMakeFiles/fastfetch.dir/src/fastfetch.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/fastfetch.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

fheroes2
<pre>./thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/dialog/dialog_resolution.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/dialog/dialog_selectcount.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/dialog/dialog_selectfile.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/dialog/dialog_selectitems.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/dialog/dialog_selectscenario.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/dialog/dialog_system_options.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/dialog/dialog_thievesguild.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/editor/editor_castle_details_window.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/editor/editor_daily_event_spec_window.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/editor/editor_daily_events_window.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/editor/editor_event_details_window.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override
clang++ -c -MD ../../fheroes2/editor/editor_interface.cpp -I../../fheroes2/agg/ -I../../fheroes2/ai/ -I../../fheroes2/army/ -I../../fheroes2/audio/ -I../../fheroes2/battle/ -I../../fheroes2/campaign/ -I../../fheroes2/castle/ -I../../fheroes2/dialog/ -I../../fheroes2/editor/ -I../../fheroes2/game/ -I../../fheroes2/gui/ -I../../fheroes2/h2d/ -I../../fheroes2/heroes/ -I../../fheroes2/image/ -I../../fheroes2/kingdom/ -I../../fheroes2/maps/ -I../../fheroes2/monster/ -I../../fheroes2/resource/ -I../../fheroes2/spell/ -I../../fheroes2/system/ -I../../fheroes2/world/ -fsigned-char -pthread -O3  -DFHEROES2_DATA=&quot;&quot;/nix/store/klbp9b0ks8kipcaknd61w1z3yi24sdf0-fheroes2-1.1.11/share/fheroes2&quot;&quot; -I/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/k77aibbd6l1sgq0fxby9pqswpk0f48z3-sdl2-compat-2.32.60-dev/include/SDL2 -I/nix/store/v5ywqvw3b7zwl6ip5467k57m9ygam3v8-SDL2_image-2.8.8/include/SDL2 -I/nix/store/nmd6hq920i5rd7j6vbvh7ws87yi5q0aj-SDL2_mixer-2.8.1-dev/include/SDL2 -I/nix/store/mwxx21p3xjimkfins3wzn5gqqa559yyy-SDL2_ttf-2.24.0/include/SDL2 -D_THREAD_SAFE -I../../engine -I../../thirdparty/libsmacker   -std=c++17 -pedantic -Wall -Wextra -Wcast-align -Wcast-qual -Wdouble-promotion -Wfloat-conversion -Wfloat-equal -Wredundant-decls -Wshadow -Wswitch-default -Wundef -Wunused -Wctor-dtor-privacy -Wextra-semi -Wmissing-declarations -Wold-style-cast -Woverloaded-virtual -Wsuggest-override  </pre>

forge-mtg
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
[INFO] Scanning for projects...
[ERROR] [ERROR] Some problems were encountered while processing the POMs:
[FATAL] Non-readable POM /nix/build/nix-17911-2624415079/source/forge-gui-android/pom.xml: Illegal byte sequence @
 @
[ERROR] The build could not read 1 project -&gt; [Help 1]
[ERROR]
[ERROR]   The project  (/nix/build/nix-17911-2624415079/source/forge-gui-android/pom.xml) has 1 error
[ERROR]     Non-readable POM /nix/build/nix-17911-2624415079/source/forge-gui-android/pom.xml: Illegal byte sequence
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/ProjectBuildingException
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 15 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- imagemagick6
- imagemagick6.dev
- imagemagick6.doc
- imagemagick6Big
- imagemagick6Big.dev
- imagemagick6Big.doc
- openshot-qt
- openshot-qt.dist
- qutebrowser-qt5
- qutebrowser-qt5.dist
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 528 packages failed to build:

- advi
- anvil-editor
- apkleaks
- apkleaks.dist
- ariang
- asc-key-to-qr-code-gif
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- asymptote
- asymptote.doc
- asymptote.info
- asymptote.man
- asymptote.tex
- augustus
- auto-multiple-choice
- autotrace
- azpainter
- ballerburg
- beamerpresenter (beamerpresenter-mupdf)
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- bitcoin-knots
- bite
- blahtexml
- blahtexml.doc
- blockhash
- bluesky-pds
- bluespec
- bluespec.doc
- browsr
- browsr.dist
- btc-rpc-explorer
- cadzinho
- caesura
- calibre-web
- calibre-web.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- cd-hit
- chatd
- ckan
- conjure
- converseen
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- dblatexFull
- ddd
- desktopToDarwinBundle
- diagrams-as-code
- diagrams-as-code.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- dmtx-utils
- documenso
- dsview
- dune3d
- electrum
- electrum.dist
- element-desktop
- factoriolab
- faircamp
- fastfetch
- fastfetch.man
- fastqc
- fheroes2
- filen-desktop
- findimagedupes
- flameshot
- forge-mtg
- foxtrotgps
- froide-govplan
- froide-govplan.dist
- fusesoc
- fusesoc.dist
- gcs
- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm
- gimp2 (gimp2Plugins.gimp)
- gimp2-with-plugins
- gimp2-with-plugins.man
- gimp2.dev (gimp2Plugins.gimp.dev)
- gimp2.man (gimp2Plugins.gimp.man)
- gimp2Plugins.bimp
- gimp2Plugins.farbfeld
- gimp2Plugins.fourier
- gimp2Plugins.gimplensfun
- gimp2Plugins.gmic
- gimp2Plugins.lightning
- gimp2Plugins.lqrPlugin
- gimp2Plugins.texturize
- gimp2Plugins.waveletSharpen
- git-cola
- git-cola.dist
- gitify
- glasgow
- glasgow.dist
- goattracker
- goattracker-stereo
- gogui
- gopro
- gpscorrelate
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- gramps
- gramps.dist
- grandorgue
- gtkwave
- gzdoom
- hackneyed
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- healthchecks
- hikounomizu
- hmcl
- honey-home
- imagemagick
- imagemagick.dev
- imagemagick.doc
- imagemagickBig
- imagemagickBig.dev
- imagemagickBig.doc
- imaginary
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- imgproxy
- inkscape
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- inkscape-with-extensions
- inkscape-with-extensions.man
- inkscape.man
- invoice2data
- invoice2data.dist
- jadx
- jetuml
- julius
- jupyter-all
- k40-whisperer
- kabeljau
- kagen
- rep (kakounePlugins.rep)
- kaminpar
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- kuro
- lanraragi
- lemmy-ui
- liblqr1
- liblqr1.dev
- libpst
- librechat
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- librum
- libsForQt5.libopenshot (plasma5Packages.libopenshot)
- libwmf
- libwmf.dev
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-unstable-with-fonts.man
- lilypond-unstable.man
- lilypond-with-fonts
- lilypond-with-fonts.man
- lilypond.man
- llpp
- logisim
- logisim-evolution
- lsix
- lua51Packages.image-nvim
- luaPackages.image-nvim (lua52Packages.image-nvim)
- lua53Packages.image-nvim
- lua54Packages.image-nvim
- luajitPackages.image-nvim
- luajitPackages.magick
- lue
- lue.dist
- lyra-cursors
- m1n1
- manga-cli
- mars-mips
- mcomix
- mcomix.dist
- mcy
- mediainfo-gui
- meld
- minizincide
- mobilizon
- movim
- mupdf
- mupdf.bin
- mupdf.dev
- mupdf.doc
- mupdf.man
- ne
- netbeans
- netgen (python313Packages.netgen-mesher)
- netlify-cli
- nip2
- nixos-icons
- noteshrink
- noteshrink.dist
- noto-fonts-color-emoji
- numix-cursor-theme
- nuweb
- ocamlPackages.plotkicadsch
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- opcua-client-gui
- opcua-client-gui.dist
- opencloud
- openroad
- opensupaplex
- paperless-ngx
- paperless-ngx.dist
- pdf2odt
- pdfarranger
- pdfarranger.dist
- pdfmixtool
- perlPackages.BarcodeZBar (perl5Packages.BarcodeZBar)
- perlPackages.BarcodeZBar.devdoc (perl5Packages.BarcodeZBar.devdoc)
- perlPackages.PerlMagick (perl5Packages.PerlMagick)
- perlPackages.PerlMagick.devdoc (perl5Packages.PerlMagick.devdoc)
- perlPackages.LaTeXML (perl5Packages.LaTeXML)
- perlPackages.LaTeXML.tex (perl5Packages.LaTeXML.tex)
- phash
- phira-free
- php82Extensions.imagick
- php83Extensions.imagick
- phpExtensions.imagick (php84Extensions.imagick)
- plakativ
- plakativ.dist
- pleroma
- pop-hp-wallpapers
- pop-wallpapers
- porn-vault
- pqiv
- previewqt
- psitransfer
- pstoedit
- pstoedit.dev
- pulseview
- python313Packages.aiounifi
- python313Packages.aiounifi.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.devolo-plc-api
- python313Packages.devolo-plc-api.dist
- python313Packages.diagrams
- python313Packages.diagrams.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.edalize
- python313Packages.edalize.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.matplotlib-sixel
- python313Packages.matplotlib-sixel.dist
- python313Packages.osc-diagram
- python313Packages.osc-diagram.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.py-pdf-parser
- python313Packages.py-pdf-parser.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.python-zbar
- python313Packages.python-zbar.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- pywal (python313Packages.pywal)
- pywal.dist (python313Packages.pywal.dist)
- python313Packages.pyzbar
- python313Packages.pyzbar.dist
- python313Packages.scooby
- python313Packages.scooby.dist
- python313Packages.segno
- python313Packages.segno.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist
- python313Packages.wagtail.dist
- python313Packages.wand
- python313Packages.wand.dist
- python313Packages.willow
- python313Packages.willow.dist
- yosys (python313Packages.yosys)
- python314Packages.aiounifi
- python314Packages.aiounifi.dist
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
- python314Packages.argos-translate-files
- python314Packages.argos-translate-files.dist
- python314Packages.cardimpose
- python314Packages.cardimpose.dist
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.devolo-plc-api
- python314Packages.devolo-plc-api.dist
- python314Packages.diagrams
- python314Packages.diagrams.dist
- python314Packages.edalize
- python314Packages.edalize.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.jianpu-ly
- python314Packages.jianpu-ly.dist
- python314Packages.libretranslate
- python314Packages.libretranslate.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.matplotlib-sixel
- python314Packages.matplotlib-sixel.dist
- python314Packages.netgen-mesher
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.osc-diagram
- python314Packages.osc-diagram.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.py-pdf-parser
- python314Packages.py-pdf-parser.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymupdf
- python314Packages.pymupdf.dist
- python314Packages.pymupdf4llm
- python314Packages.pymupdf4llm.dist
- python314Packages.python-zbar
- python314Packages.python-zbar.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- python314Packages.pyvips
- python314Packages.pyvips.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.pywal
- python314Packages.pywal.dist
- python314Packages.pyzbar
- python314Packages.pyzbar.dist
- python314Packages.scooby
- python314Packages.scooby.dist
- python314Packages.segno
- python314Packages.segno.dist
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-factories.dist
- python314Packages.wagtail-localize
- python314Packages.wagtail-localize.dist
- python314Packages.wagtail-modeladmin
- python314Packages.wagtail-modeladmin.dist
- python314Packages.wagtail.dist
- python314Packages.wand
- python314Packages.wand.dist
- python314Packages.willow
- python314Packages.willow.dist
- python314Packages.yosys
- pywal16
- pywal16.dist
- q2pro
- qalculate-gtk
- qr-backup
- quark-goldleaf
- qutebrowser
- qutebrowser.dist
- ranger
- ranger.dist
- remmina
- rubyPackages.rmagick (rubyPackages_3_3.rmagick)
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_4.rmagick
- rubyPackages_3_4.ruby-vips
- rubyPackages_3_5.rmagick
- rubyPackages_3_5.ruby-vips
- saga
- sby
- sgfutils
- sharkey
- shipwright
- signaturepdf
- silice
- sioyek
- skribilo
- smuview
- snapweb
- spatialite-gui
- supersonic
- switcheroo
- synfigstudio
- system76-wallpapers
- t-rec
- termpdfpy
- termpdfpy.dist
- terracotta
- tests.pkg-config.defaultPkgConfigPackages.ImageMagick
- tests.pkg-config.defaultPkgConfigPackages.MagickWand
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- texpresso
- thonny
- thonny.dist
- timelapse-deflicker
- ttygif
- turtle
- turtle.dist
- twitter-color-emoji
- ueberzugpp
- urn-timer
- vanillara
- vanillatd
- vcs
- viking
- vimPlugins.image-nvim
- vips
- vips.bin
- vips.dev
- vips.man
- vipsdisp
- virt-manager
- visp
- wallust
- weka
- whatsapp-emoji-font
- win2xcur
- win2xcur.dist
- windowmaker
- wv
- xarchiver
- xchm
- xemu
- xfig
- yazi
- yosys-bluespec
- yosys-synlig
- ytfzf
- yunfaavatar
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf
- zbar
- zbar.dev
- zbar.doc
- zbar.lib
- zbar.man
