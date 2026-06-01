From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] R updates
Date: Mon, 01 Jun 2026 21:35:40 +0000
Message-ID: <523821.c4596704742@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821#issuecomment-4596704742
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523821`
Commit: `2f5857b93e610106fa95f649ce3360e4437fe04a`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 2 packages failed to build:

- ocamlPackages.ocaml-r (ocamlPackages_latest.ocaml-r)
- yap

  :white_check_mark: 39 packages built:

- R
- diffoscope
- git-unroll
- golden-cheetah-bin
- jetbrains.dataspell
- macaulay2
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresql18Packages.plr
- pyspread
- python313Packages.cnvkit
- python313Packages.otter-grader
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.otter-grader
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
- sage
- sageWithDoc
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r

---

ocamlPackages.ocaml-r
<pre>Done: 81% (259/317, 58 left, 6 failed) (jobs: 6)

Done: 82% (263/317, 54 left, 6 failed) (jobs: 4)

Done: 85% (272/317, 45 left, 6 failed) (jobs: 5)

Done: 88% (279/317, 38 left, 6 failed) (jobs: 4)

Done: 88% (282/317, 35 left, 6 failed) (jobs: 6)

Done: 91% (289/317, 28 left, 6 failed) (jobs: 4)

Done: 93% (296/317, 21 left, 6 failed) (jobs: 3)

Done: 94% (299/317, 18 left, 6 failed) (jobs: 3)

Done: 94% (301/317, 16 left, 6 failed) (jobs: 2)

Done: 95% (303/317, 14 left, 6 failed) (jobs: 1)
                                                </pre>

yap
<pre>  181 |     YAP_Term t, ot, t0;
      |                 ^~
/build/source/library/matrix/matrix.c:197:7: warning: &#x27;t0&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  197 |   *tf = t0;
      |   ~~~~^~~~
/build/source/library/matrix/matrix.c:181:21: note: &#x27;t0&#x27; was declared here
  181 |     YAP_Term t, ot, t0;
      |                     ^~
[ 96%] Built target tries
[ 96%] Built target itries
/build/source/CXX/yapi.cpp: In member function &#x27;Term YAPEngine::fun(Term)&#x27;:
/build/source/CXX/yapi.cpp:796:17: warning: array subscript 0 is outside array bounds of &#x27;Term [0]&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Warray-bounds-Warray-bounds=8;;]
  796 |     HR[2] = ts[1];
      |             ~~~~^
cc1plus: note: source object is likely at address zero
[ 97%] Linking C shared library libYAPMatrix.so
[ 98%] Linking CXX shared library libYAP++.so
[ 98%] Built target YAPMatrix
[ 98%] Built target YAP++
make: *** [Makefile:156: all] Error 2</pre>
