From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [Backport release-26.05] texlive: merge withDocs, tlDeps updates and remove texlive.combine from the documentation
Date: Mon, 25 May 2026 13:24:53 +0000
Message-ID: <523671.c4534616474@nixpkgs.nixlore.dev>
In-Reply-To: <523671@nixpkgs.nixlore.dev>
References: <523671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523671#issuecomment-4534616474
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523671`
Commit: `6081b0320c52159deb4798f3e0ae0c9aa2dd2f17`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 11 packages failed to build:

- opensplatWithRocm
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python314Packages.aerosandbox
- python314Packages.aerosandbox.dist
- python314Packages.neuralfoil
- python314Packages.neuralfoil.dist
- sage
- sageWithDoc

  :white_check_mark: 381 packages built:

- R
- R.man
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
- auto-multiple-choice.man
- auto-multiple-choice.tex
- auto-multiple-choice.texdoc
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
- convertx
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
- extractpdfmark
- fastcap
- fastcap.doc
- flexget
- flexget.dist
- frescobaldi
- frescobaldi.dist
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
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- haskellPackages.reanimate
- haskellPackages.reanimate.data
- haskellPackages.reanimate.doc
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
- lilypond-unstable-with-fonts.man
- lilypond-unstable.man
- lilypond-with-fonts
- lilypond-with-fonts.man
- lilypond.man
- luksmeta
- macaulay2
- manim (python313Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python313Packages.manim.dist)
- mdbook-pandoc
- mim-solvers
- mitscheme
- mitschemeX11
- mmixware
- mpvScripts.autosub
- ndcurves
- ndcurves.doc
- ne
- nixpkgs-manual
- nuweb
- ocamlPackages.ocaml-r (ocamlPackages_latest.ocaml-r)
- open-webui
- open-webui.dist
- openmolcas
- opentx
- paperwork
- paperwork.dist
- pari
- pinocchio
- pinocchio.doc
- polymake
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresql18Packages.plr
- pyspread
- pyspread.dist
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
- python313Packages.fpylll
- python313Packages.fpylll.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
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
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python313Packages.tsid
- python313Packages.tsid.doc
- python314Packages.aligator
- python314Packages.aligator.doc
- python314Packages.casadi
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.crocoddyl
- python314Packages.crocoddyl.doc
- python314Packages.cypari
- python314Packages.cypari.dist
- python314Packages.cypari2
- python314Packages.cypari2.dist
- python314Packages.dot2tex
- python314Packages.dot2tex.dist
- python314Packages.example-robot-data
- python314Packages.example-robot-data.doc
- python314Packages.fpylll
- python314Packages.fpylll.dist
- python314Packages.jianpu-ly
- python314Packages.jianpu-ly.dist
- python314Packages.manim
- python314Packages.manim.dist
- python314Packages.manimgl
- python314Packages.manimgl.dist
- python314Packages.mim-solvers
- python314Packages.ndcurves
- python314Packages.ndcurves.doc
- python314Packages.pinocchio
- python314Packages.pinocchio.doc
- python314Packages.pylatex
- python314Packages.pylatex.dist
- python314Packages.pypandoc
- python314Packages.pypandoc.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- python314Packages.rchitect
- python314Packages.rchitect.dist
- python314Packages.recoll
- python314Packages.rivet
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-rinterface.dist
- python314Packages.rpy2-robjects
- python314Packages.rpy2-robjects.dist
- python314Packages.rpy2.dist
- python314Packages.snappy
- python314Packages.snappy.dist
- python314Packages.snappy.doc
- python314Packages.sphinxcontrib-bayesnet
- python314Packages.sphinxcontrib-bayesnet.dist
- python314Packages.sphinxcontrib-tikz
- python314Packages.sphinxcontrib-tikz.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- python314Packages.torchWithRocm
- python314Packages.torchWithRocm.cxxdev
- python314Packages.torchWithRocm.dev
- python314Packages.torchWithRocm.dist
- python314Packages.torchWithRocm.lib
- python314Packages.tsid
- python314Packages.tsid.doc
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
- rocmPackages.rocprofiler-sdk
- rocmPackages.rocprofiler-sdk.dev
- rocmPackages.rocr-debug-agent
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sagetex.tex
- scmutils
- singular
- skribilo
- solfege
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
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
- tests.texlive.l3build
- tests.texlive.opentype-fonts.lualatex
- tests.texlive.opentype-fonts.xelatex
- tests.texlive.repstopdf
- tests.texlive.rpdfcrop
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
- texliveFullWithDocs
- texliveFullWithDocs.info
- texliveFullWithDocs.man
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
- topcom
- tsid
- tsid.doc
- unstructured-api
- visp
- vscode-extensions.reditorsupport.r
- wayback-machine-archiver
- wayback-machine-archiver.dist
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc
- yap
- yosys-bluespec
- zettlr

---

Error logs: `x86_64-linux`

opensplatWithRocm
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j2
[1/23] Building HIP object CMakeFiles/gsplat.dir/rasterizer/gsplat/forward.cu.o
[2/23] Building HIP object CMakeFiles/gsplat.dir/rasterizer/gsplat/backward.cu.o
[3/23] Building CXX object CMakeFiles/gsplat_cpu.dir/rasterizer/gsplat-cpu/gsplat_cpu.cpp.o
[4/23] Linking CXX static library libgsplat_cpu.a
[5/23] Building HIP object CMakeFiles/gsplat.dir/rasterizer/gsplat/bindings.cu.o
Job completed: CMakeFiles/gsplat.dir/rasterizer/gsplat/bindings.cu.o
[6/23] Linking CXX static library libgsplat.a
[7/23] Building CXX object CMakeFiles/opensplat.dir/point_io.cpp.o
[8/23] Building CXX object CMakeFiles/opensplat.dir/opensplat.cpp.o
[9/23] Building CXX object CMakeFiles/opensplat.dir/model.cpp.o
FAILED: [code=1] CMakeFiles/opensplat.dir/model.cpp.o
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/g++ -DCXXOPTS_USE_UNICODE -DGLOG_USE_GLOG_EXPORT -DUSE_C10D_GLOO -DUSE_C10D_NCCL -DUSE_DISTRIBUTED -DUSE_HIP -DUSE_PROF_API=1 -DUSE_RPC -DUSE_TENSORPIPE -D__HIP_PLATFORM_AMD__ -D__HIP_PLATFORM_AMD__=1 -I/build/source/rasterizer -I/opt/rocm/include -isystem /nix/store/a6cj6j2qaz9dz9h1vanjy3i2r38bckb6-python3.13-torch-2.11.0-dev/include/torch/csrc/api/include -isystem /nix/store/7plaxbdhzs7y3zi10lkajnfmb2iaslqv-hiprand-7.2.3/include/hiprand -isystem /nix/store/cs7brbmiwi5km3n07cyh59yb2vs1wzr9-rocrand-7.2.3/include/rocrand -isystem /nix/store/cs7brbmiwi5km3n07cyh59yb2vs1wzr9-rocrand-7.2.3/include -isystem /nix/store/2cqwrx8kxrp24grqmz36diiqyly5p54m-opencv-4.13.0/include/opencv4 -O3 -DNDEBUG -std=gnu++17 -DAPP_VERSION=\&quot;1.1.5\&quot; -DAPP_REVISION=\&quot;dev\&quot; -fPIC -D__HIP_PLATFORM_AMD__=1 -DCUDA_HAS_FP16=1 -DUSE_ROCM -D__HIP_NO_HALF_OPERATORS__=1 -D__HIP_NO_HALF_CONVERSIONS__=1 -DTORCH_HIP_VERSION=702 -Wno-shift-count-negative -Wno-shift-count-overflow -DCAFFE2_USE_MIOPEN -DTHRUST_DEVICE_SYSTEM=THRUST_DEVICE_SYSTEM_HIP -DHIPBLAS_V2 -DHIP_ENABLE_WARP_SYNC_BUILTINS -DHIPBLASLT_OUTER_VEC -DUSE_ROCM_CK_GEMM -I/nix/store/4dn9hz9kl3fvcr4y09n6vdr302bldwcj-icu4c-76.1-dev/include -MD -MT CMakeFiles/opensplat.dir/model.cpp.o -MF CMakeFiles/opensplat.dir/model.cpp.o.d -o CMakeFiles/opensplat.dir/model.cpp.o -c /build/source/model.cpp
/build/source/model.cpp: In member function &#x27;void Model::afterTrain(int)&#x27;:
/build/source/model.cpp:455:31: error: &#x27;c10::hip::HIPCachingAllocator&#x27; has not been declared
  455 |                     c10::hip::HIPCachingAllocator::emptyCache();
      |                               ^~~~~~~~~~~~~~~~~~~
[10/23] Building CXX object CMakeFiles/opensplat.dir/nerfstudio.cpp.o
ninja: build stopped: subcommand failed.</pre>

python313Packages.aerosandbox
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for AeroSandbox-4.2.8-py3-none-any.whl
  - casadi not installed
  - neuralfoil not installed</pre>
