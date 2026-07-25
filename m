From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] R updates
Date: Sat, 25 Jul 2026 03:33:55 +0000
Message-ID: <539315.c5076704926@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315#issuecomment-5076704926
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539315`
Commit: `2e05bb6390d582ce9f66792809e418b25455ed90`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 5 packages failed to build:

- python313Packages.otter-grader
- python314Packages.otter-grader
- sage
- sageWithDoc
- yap

  :white_check_mark: 42 packages built:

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
- postgresqlPackages.plr (postgresql18Packages.plr)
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
- radian
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 4 packages failed to build:

- python313Packages.otter-grader
- python314Packages.otter-grader
- sage
- sageWithDoc

  :white_check_mark: 41 packages built:

- R
- ark
- breseq
- diffoscope
- git-unroll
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
- postgresqlPackages.plr (postgresql18Packages.plr)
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
- radian
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r

---
### `aarch64-darwin`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 4 packages failed to build:

- python313Packages.otter-grader
- python314Packages.otter-grader
- sage
- sageWithDoc

  :white_check_mark: 36 packages built:

- R
- ark
- breseq
- diffoscope
- git-unroll
- jupyter-all
- macaulay2
- ocamlPackages.ocaml-r
- ocamlPackages_latest.ocaml-r
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresql17Packages.plr
- postgresqlPackages.plr (postgresql18Packages.plr)
- postgresql19Packages.plr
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
- radian
- resorter
- rstudio
- rstudioWrapper
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r

---

yap
<pre>make[2]: *** [packages/real/CMakeFiles/YAPR.dir/build.make:79: packages/real/CMakeFiles/YAPR.dir/real.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1464: packages/real/CMakeFiles/YAPR.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 95%] Building C object library/tries/CMakeFiles/tries.dir/base_tries.c.o
[ 95%] Building C object library/tries/CMakeFiles/tries.dir/tries.c.o
[ 96%] Linking C shared library libYAPmyddas.so
[ 96%] Built target YAPMatrix
[ 96%] Building C object library/tries/CMakeFiles/itries.dir/base_itries.c.o
[ 97%] Building C object library/tries/CMakeFiles/itries.dir/itries.c.o
/build/source/library/tries/base_itries.c: In function &#x27;itrie_data_load&#x27;:
/build/source/library/tries/base_itries.c:58:3: warning: ignoring return value of &#x27;fscanf&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   58 |   fscanf(file,  Int_FORMAT &quot; &quot;  Int_FORMAT &quot; &quot;  Int_FORMAT, &amp;pos, &amp;neg, &amp;timestamp);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 97%] Built target YAPmyddas
[ 97%] Linking C shared library itries.so
[ 98%] Linking C shared library tries.so
[ 98%] Built target itries
[ 98%] Built target tries
[ 98%] Built target STARTUP
make: *** [Makefile:156: all] Error 2</pre>
