From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] R updates
Date: Sat, 25 Jul 2026 23:49:46 +0000
Message-ID: <539315.c5081090433@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315#issuecomment-5081090433
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539315`
Commit: `01ca76dcbc3e48f87d60aca98d9429f4c3edcbef`

---
### `x86_64-linux`

  :fast_forward: 13 packages marked as broken and skipped:

- haskellPackages.H
- haskellPackages.bbi
- haskellPackages.bioinformatics-toolkit
- haskellPackages.birch-beer
- haskellPackages.clustering
- haskellPackages.convert-annotation
- haskellPackages.differential
- haskellPackages.hierarchical-spectral-clustering
- haskellPackages.ihaskell-inline-r
- haskellPackages.inline-r
- haskellPackages.modularity
- haskellPackages.spectral-clustering
- haskellPackages.too-many-cells

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 5 packages failed to build:

- python313Packages.otter-grader
- python314Packages.otter-grader
- sage
- sageWithDoc
- yap

  :white_check_mark: 44 packages built:

- R
- ark
- breseq
- diffoscope
- git-unroll
- golden-cheetah-bin
- jasp-desktop
- jetbrains.dataspell
- jupyter-all
- macaulay2
- ocamlPackages.ocaml-r
- ocamlPackages_latest.ocaml-r
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresql17Packages.plr
- postgresql18Packages.plr
- postgresql19Packages.plr
- pyspread
- python313Packages.cnvkit
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- rWrapper
- radian
- radianWrapper
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- spark
- spark3
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r

---

yap
<pre>  181 |     YAP_Term t, ot, t0;
      |                 ^~
/build/source/library/matrix/matrix.c:197:7: warning: &#x27;t0&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  197 |   *tf = t0;
      |   ~~~~^~~~
/build/source/library/matrix/matrix.c:181:21: note: &#x27;t0&#x27; was declared here
  181 |     YAP_Term t, ot, t0;
      |                     ^~
/build/source/CXX/yapi.cpp: In member function &#x27;Term YAPEngine::fun(Term)&#x27;:
/build/source/CXX/yapi.cpp:796:17: warning: array subscript 0 is outside array bounds of &#x27;Term [0]&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Warray-bounds-Warray-bounds=8;;]
  796 |     HR[2] = ts[1];
      |             ~~~~^
cc1plus: note: source object is likely at address zero
[ 97%] Linking CXX shared library libYAP++.so
[ 97%] Linking C shared library itries.so
[ 97%] Built target YAP++
[ 98%] Linking C shared library libYAPMatrix.so
[ 98%] Built target itries
[ 98%] Built target YAPMatrix
make: *** [Makefile:156: all] Error 2</pre>
