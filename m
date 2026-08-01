From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: fix Darwin build
Date: Sat, 01 Aug 2026 00:49:59 +0000
Message-ID: <547918.c5148689714@nixpkgs.nixlore.dev>
In-Reply-To: <547918@nixpkgs.nixlore.dev>
References: <547918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547918#issuecomment-5148689714
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4776b90`](https://github.com/Defelo/nixpkgs-review-gha/commit/4776b90b26d4ceeaf6feab56ea16d925bf43a1a6))

Command: `nixpkgs-review pr 547918`
Commit: [`ca9aa001239d9fbee25214eb42aeeec4bcf6c7b5`](https://github.com/NixOS/nixpkgs/commit/ca9aa001239d9fbee25214eb42aeeec4bcf6c7b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca9aa001239d9fbee25214eb42aeeec4bcf6c7b5..pull/547918/head))
Merge: [`6b47de2405421ac3401c89d49de30666058aadfb`](https://github.com/NixOS/nixpkgs/commit/6b47de2405421ac3401c89d49de30666058aadfb)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/30672263119/attempts/1

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 14 packages still failing to build (also failed on master):

- advi
- git-sim
- gnucobol
- manim-slides
- nmstate
- python313Packages.otter-grader
- python313Packages.recoll
- python314Packages.otter-grader
- recoll (python314Packages.recoll)
- ratpoints
- recoll-nox
- sage
- sageWithDoc
- tests.texlive.binaries

  :white_check_mark: 192 packages built:

- R
- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-playwright
- aligator
- ark
- asciidoc-full
- asciidoc-full-with-plugins
- asymptote
- auctex
- auto-multiple-choice
- blahtexml
- bluespec
- bonmin
- breseq
- c-intro-and-ref
- casadi
- catdvi
- cddlib
- cgt-calc
- clearly-u
- console-setup
- creep
- crocoddyl
- dblatex
- dblatexFull
- dia
- dictdDBs.wiktionary
- dictdDBs.wordnet
- diffoscope
- dot2tex
- eclib
- efont-unicode
- envypn-font
- extractpdfmark
- flexget
- gap
- gap-full
- gap-minimal
- gfan
- giac
- git-unroll
- gohufont
- gp2c
- haskellPackages.casadi-bindings-internal
- haskellPackages.reanimate
- inkscape-extensions.textext
- jupyter-all
- rep (kakounePlugins.rep)
- latte-integrale
- lcalc
- libfaketime
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- macaulay2
- manim
- mdbook-pandoc
- mim-solvers
- mmixware
- mpvScripts.autosub
- ndcurves
- ne
- nuweb
- ocamlPackages.ocaml-r
- ocamlPackages_latest.ocaml-r
- pari
- pinocchio
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresql17Packages.plr
- postgresqlPackages.plr (postgresql18Packages.plr)
- postgresql19Packages.plr
- python313Packages.aerosandbox
- python313Packages.aligator
- python313Packages.casadi
- python313Packages.cnvkit
- python313Packages.crocoddyl
- python313Packages.cypari
- python313Packages.cypari2
- python313Packages.dot2tex
- python313Packages.example-robot-data
- python313Packages.fpylll
- python313Packages.jianpu-ly
- python313Packages.manim
- python313Packages.manimgl
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.neuralfoil
- python313Packages.pinocchio
- python313Packages.pylatex
- python313Packages.pypandoc
- python313Packages.pytikz-allefeld
- python313Packages.rchitect
- python313Packages.rivet
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python313Packages.snappy
- python313Packages.sphinxcontrib-bayesnet
- python313Packages.sphinxcontrib-tikz
- python313Packages.subliminal
- python313Packages.tsid
- python314Packages.aerosandbox
- python314Packages.aligator
- python314Packages.casadi
- python314Packages.cnvkit
- python314Packages.crocoddyl
- python314Packages.cypari
- python314Packages.cypari2
- python314Packages.dot2tex
- python314Packages.example-robot-data
- python314Packages.fpylll
- python314Packages.jianpu-ly
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.mim-solvers
- python314Packages.ndcurves
- python314Packages.neuralfoil
- python314Packages.pinocchio
- python314Packages.pylatex
- python314Packages.pypandoc
- python314Packages.pytikz-allefeld
- python314Packages.rchitect
- rivet (python314Packages.rivet)
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- python314Packages.snappy
- python314Packages.sphinxcontrib-bayesnet
- python314Packages.sphinxcontrib-tikz
- python314Packages.subliminal
- python314Packages.tsid
- quarto
- radian
- resorter
- rstudio
- rstudioWrapper
- sagetex
- sequoia-git
- siji
- singular
- skewrun
- skribilo
- snappy-topology
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- sympow
- tests.pkg-config.defaultPkgConfigPackages.libR
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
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
- texliveBookPub
- texliveConTeXt
- texliveFull
- texliveFullWithDocs
- texliveGUST
- texliveInfraOnly
- texliveMedium
- texliveMinimal
- texliveSmall
- texliveTeTeX
- texmacs
- topcom
- tsid
- ucs-fonts
- uni-vga
- unifont
- unstructured-api
- vscode-extensions.reditorsupport.r
- yosys-bluespec
