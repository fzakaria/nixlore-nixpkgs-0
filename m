From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core{,-big}: fix build with gcc15
Date: Wed, 03 Dec 2025 13:21:13 +0000
Message-ID: <467049.c3606831216@nixpkgs.nixlore.dev>
In-Reply-To: <467049@nixpkgs.nixlore.dev>
References: <467049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467049#issuecomment-3606831216
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467049`
Commit: `dfc264fe5fc47f165d79fc756507debe12f81fd8`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- frescobaldi
- frescobaldi.dist
- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 6 packages failed to build:

- hqplayer-desktop
- hqplayer-desktop.doc
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  :white_check_mark: 400 packages built:

- R
- R.tex
- advi
- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- aligator
- aligator.doc
- apostrophe
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- asymptote
- asymptote.doc
- asymptote.info
- asymptote.man
- asymptote.tex
- auctex
- auctex.tex
- auto-multiple-choice
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- bonmin
- c-intro-and-ref
- casadi
- catdvi
- catdvi.dev
- cddlib
- cgt-calc
- cgt-calc.dist
- clevis
- clevis.man
- crocoddyl
- crocoddyl.doc
- dblatex
- dblatexFull
- denemo
- dia
- diffoscope
- diffoscope.dist
- diffoscope.man
- digikam
- disorderfs
- dot2tex (python313Packages.dot2tex)
- dot2tex.dist (python313Packages.dot2tex.dist)
- eclib
- enblend-enfuse
- evince
- evince.dev
- evince.devdoc
- extractpdfmark
- fastcap
- fastcap.doc
- gap
- gap-full
- gap-minimal
- gfan
- giac
- giac-with-xcas
- giac.doc
- git-sim
- git-sim.dist
- git-unroll
- gnucobol
- gnucobol.bin
- gnucobol.dev
- gnucobol.lib
- go-away
- golden-cheetah-bin
- gp2c
- guile-irregex
- guile-json-rpc
- guile-lsp-server
- guile-srfi-145
- guile-srfi-180
- gummi
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.xyce
xyce-paralleldoc
- haskellPackages.ihaskell-inline-r
- haskellPackages.ihaskell-inline-r.doc
- haskellPackages.inline-r
- haskellPackages.inline-r.doc
- herwig
- hid-tools
- hid-tools.dist
- hugin
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- iotas
- ipe
- jasp-desktop
- jetbrains.dataspell
- rep (kakounePlugins.rep)
- klipper-firmware
- klipper-flash
- latte-integrale
- lcalc
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- luksmeta
- manga-cli
- manim
- manim-slides
- manim-slides.dist
- manim.dist
- mate.atril
- mdbook-pandoc
- mim-solvers
- mitscheme
- mitschemeX11
- mpvScripts.autosub
- ndcurves
- ndcurves.doc
- ne
- nuweb
- ocamlPackages.ocaml-r
- open-webui
- open-webui.dist
- openmolcas
- opentx
- paperwork
- paperwork.dist
- pari
- phosh
- phosh-mobile-settings
- pinocchio
- pinocchio.doc
- polymake
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresql18Packages.plr
- python312Packages.aerosandbox
- python312Packages.aerosandbox.dist
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.casadi
- python312Packages.cnvkit
- python312Packages.cnvkit.dist
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.cypari
- python312Packages.cypari.dist
- python312Packages.cypari2
- python312Packages.cypari2.dist
- python312Packages.dot2tex
- python312Packages.dot2tex.dist
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.fpylll
- python312Packages.fpylll.dist
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python312Packages.manimgl
- python312Packages.manimgl.dist
- python312Packages.mim-solvers
- python312Packages.ndcurves
- python312Packages.ndcurves.doc
- python312Packages.neuralfoil
- python312Packages.neuralfoil.dist
- python312Packages.pgmpy
- python312Packages.pgmpy.dist
- python312Packages.pinocchio
- python312Packages.pinocchio.doc
- python312Packages.pylatex
- python312Packages.pylatex.dist
- python312Packages.pypandoc
- python312Packages.pypandoc.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.rchitect
- python312Packages.rchitect.dist
- python312Packages.recoll
- python312Packages.rivet
- python312Packages.rpy2
- python312Packages.rpy2-rinterface
- python312Packages.rpy2-rinterface.dist
- python312Packages.rpy2-robjects
- python312Packages.rpy2-robjects.dist
- python312Packages.rpy2.dist
- python312Packages.snappy
- python312Packages.snappy.dist
- python312Packages.snappy.doc
- python312Packages.sphinxcontrib-bayesnet
- python312Packages.sphinxcontrib-bayesnet.dist
- python312Packages.sphinxcontrib-tikz
- python312Packages.sphinxcontrib-tikz.dist
- python312Packages.subliminal
- python312Packages.subliminal.dist
- python312Packages.syne-tune
- python312Packages.syne-tune.dist
- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib
- python312Packages.tsid
- python312Packages.tsid.doc
- python312Packages.xgboost
- python312Packages.xgboost.dist
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.casadi
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.cypari
- python313Packages.cypari.dist
- python313Packages.cypari2
- python313Packages.cypari2.dist
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.fpylll
- python313Packages.fpylll.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.pylatex
- python313Packages.pylatex.dist
- python313Packages.pypandoc
- python313Packages.pypandoc.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.rchitect
- python313Packages.rchitect.dist
- recoll (python313Packages.recoll)
- rivet (python313Packages.rivet)
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-rinterface.dist
- python313Packages.rpy2-robjects
- python313Packages.rpy2-robjects.dist
- python313Packages.rpy2.dist
- snappy-topology (python313Packages.snappy)
- snappy-topology.dist (python313Packages.snappy.dist)
- snappy-topology.doc (python313Packages.snappy.doc)
- python313Packages.sphinxcontrib-bayesnet
- python313Packages.sphinxcontrib-bayesnet.dist
- python313Packages.sphinxcontrib-tikz
- python313Packages.sphinxcontrib-tikz.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python313Packages.tsid
- python313Packages.tsid.doc
- python313Packages.xgboost
- python313Packages.xgboost.dist
- qmk
- qmk.dist
- quarto
- radian
- radian.dist
- ratpoints
- ravedude
- recoll-nox
- resorter
- rocmPackages.rccl
- rocmPackages.rdc
- rocmPackages.rdc.doc
- rocmPackages.rocdbgapi
- rocmPackages.rocdbgapi.doc
- rocmPackages.rocgdb
- rocmPackages.rocprofiler
- rocmPackages.rocprofiler-register
- rocmPackages.rocr-debug-agent
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
- sagetex.tex
- scmutils
- singular
- skribilo
- solfege
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- sushi
- sympow
- tang
- tang.man
- tests.pkg-config.defaultPkgConfigPackages.libR
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.chktex
- tests.texlive.context
- tests.texlive.defaultLanguage.etex
- tests.texlive.defaultLanguage.latex
- tests.texlive.defaultLanguage.luatex
- tests.texlive.dvipng.basic
- tests.texlive.dvipng.ghostscript
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.opentype-fonts.lualatex
- tests.texlive.opentype-fonts.xelatex
- tests.texlive.repstopdf
- tests.texlive.rpdfcrop
- tests.texlive.shebangs
- tests.texlive.texdoc
- texliveBasic
- texliveBasic.info
- texliveBasic.man
- texliveBookPub
- texliveBookPub.info
- texliveBookPub.man
- texliveConTeXt
- texliveConTeXt.info
- texliveConTeXt.man
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveGUST
- texliveGUST.info
- texliveGUST.man
- texliveInfraOnly
- texliveInfraOnly.info
- texliveInfraOnly.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- texliveMinimal
- texliveMinimal.info
- texliveMinimal.man
- texliveSmall
- texliveSmall.info
- texliveSmall.man
- texliveTeTeX
- texliveTeTeX.info
- texliveTeTeX.man
- texmacs
- thepeg
- therion
- tinygo
- tsid
- tsid.doc
- unstructured-api
- visp
- vscode-extensions.reditorsupport.r
- wayback-machine-archiver
- wayback-machine-archiver.dist
- xgboost
- xgboostWithCuda
- yap
- yosys-bluespec
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_core.bin
- zathuraPkgs.zathura_core.dev
- zathuraPkgs.zathura_core.man
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_pdf_poppler
- zathuraPkgs.zathura_ps
- zettlr

---

Error logs: `x86_64-linux`

xyce
<pre>checking for uname... yes
checking for amd_valid in -lamd... yes
checking for main in -lteuchoscore... yes
configure: WARNING: Unable to find export file: Makefile.export.Teuchos.  Using predefined library dependencies.
checking for main in -lteuchoscore... (cached) yes
checking for main in -lteuchosremainder... yes
checking for main in -lteuchosnumerics... yes
checking for main in -lteuchoscomm... yes
checking for main in -lteuchosparameterlist... yes
checking for trilinos_klu_defaults in -ltrilinosss... yes
configure: WARNING: Unable to find export file: Makefile.export.Triutils.  Using predefined library dependencies.
checking for main in -ltriutils... yes
configure: WARNING: Unable to find export file: Makefile.export.Epetra.  Using predefined library dependencies.
checking for main in -lepetra... yes
configure: WARNING: Unable to find export file: Makefile.export.EpetraExt.  Using predefined library dependencies.
checking for main in -lepetraext... yes
checking for g++ -std=gnu++11 options needed to detect all undeclared functions... none needed
checking whether HAVE_TEUCHOS_COMPLEX is declared... yes
checking for Teuchos_SerialDenseMatrix.hpp... no
configure: error: Unable to compile a test program against Trilinos that includes Teuchos_Serial_DenseMatrix.hpp.  It is possible Trilinos was not properly configured or the environment has changed since Trilinos was installed.  See config.log for more information.</pre>

xyce-parallel
<pre>checking for library containing MPI_Bcast... none required
checking for amd_valid in -lamd... yes
checking for main in -lteuchoscore... yes
configure: WARNING: Unable to find export file: Makefile.export.Teuchos.  Using predefined library dependencies.
checking for main in -lteuchoscore... (cached) yes
checking for main in -lteuchosremainder... yes
checking for main in -lteuchosnumerics... yes
checking for main in -lteuchoscomm... yes
checking for main in -lteuchosparameterlist... yes
checking for trilinos_klu_defaults in -ltrilinosss... yes
configure: WARNING: Unable to find export file: Makefile.export.Triutils.  Using predefined library dependencies.
checking for main in -ltriutils... yes
configure: WARNING: Unable to find export file: Makefile.export.Epetra.  Using predefined library dependencies.
checking for main in -lepetra... yes
configure: WARNING: Unable to find export file: Makefile.export.EpetraExt.  Using predefined library dependencies.
checking for main in -lepetraext... yes
checking for mpicxx -std=gnu++11 options needed to detect all undeclared functions... none needed
checking whether HAVE_TEUCHOS_COMPLEX is declared... yes
checking for Teuchos_SerialDenseMatrix.hpp... no
configure: error: Unable to compile a test program against Trilinos that includes Teuchos_Serial_DenseMatrix.hpp.  It is possible Trilinos was not properly configured or the environment has changed since Trilinos was installed.  See config.log for more information.</pre>

---

`xyce`, `xyce-parallel` and `hqplayer-desktop` fail to build on `master`
