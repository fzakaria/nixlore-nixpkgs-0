From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superlu_dist: fix build with mpich
Date: Mon, 01 Dec 2025 22:10:41 +0000
Message-ID: <466959.c3599179478@nixpkgs.nixlore.dev>
In-Reply-To: <466959@nixpkgs.nixlore.dev>
References: <466959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466959#issuecomment-3599179478
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466959 -p superlu_dist.tests.mpich -p superlu_dist`
Commit: [`7f44def4e25b66c4577ad52436ad37ff7a0fd3dc`](https://github.com/NixOS/nixpkgs/commit/7f44def4e25b66c4577ad52436ad37ff7a0fd3dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f44def4e25b66c4577ad52436ad37ff7a0fd3dc..pull/466959/head))
Merge: [`fffabbce7201adf0712d9cff30ffb831ed283c7a`](https://github.com/NixOS/nixpkgs/commit/fffabbce7201adf0712d9cff30ffb831ed283c7a)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/19838906236

---
### `x86_64-linux`

  :x: 1 package failed to build:

- superlu_dist.tests.mpich

  :white_check_mark: 1 package built:

- superlu_dist

---

Error logs: `x86_64-linux`

superlu_dist.tests.mpich
<pre>	  1 - pdtest_1x1_1_2_8_20_SP (Failed)
	  2 - pdtest_1x1_3_2_8_20_SP (Failed)
	  3 - pdtest_1x2_1_2_8_20_SP (Failed)
	  4 - pdtest_1x2_3_2_8_20_SP (Failed)
	  5 - pdtest_1x3_1_2_8_20_SP (Failed)
	  6 - pdtest_1x3_3_2_8_20_SP (Failed)
	  7 - pdtest_2x1_1_2_8_20_SP (Failed)
	  8 - pdtest_2x1_3_2_8_20_SP (Failed)
	  9 - pdtest_2x2_1_2_8_20_SP (Failed)
	 10 - pdtest_2x2_3_2_8_20_SP (Failed)
	 11 - pdtest_2x3_1_2_8_20_SP (Failed)
	 12 - pdtest_2x3_3_2_8_20_SP (Failed)
	 13 - pdtest_5x1_1_2_8_20_SP (Failed)
	 14 - pdtest_5x1_3_2_8_20_SP (Failed)
	 15 - pdtest_5x2_1_2_8_20_SP (Failed)
	 16 - pdtest_5x2_3_2_8_20_SP (Failed)
	 17 - pdtest_5x3_1_2_8_20_SP (Failed)
	 18 - pdtest_5x3_3_2_8_20_SP (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- superlu_dist.tests.mpich

  :white_check_mark: 1 package built:

- superlu_dist

---

Error logs: `aarch64-linux`

superlu_dist.tests.mpich
<pre>	  1 - pdtest_1x1_1_2_8_20_SP (Failed)
	  2 - pdtest_1x1_3_2_8_20_SP (Failed)
	  3 - pdtest_1x2_1_2_8_20_SP (Failed)
	  4 - pdtest_1x2_3_2_8_20_SP (Failed)
	  5 - pdtest_1x3_1_2_8_20_SP (Failed)
	  6 - pdtest_1x3_3_2_8_20_SP (Failed)
	  7 - pdtest_2x1_1_2_8_20_SP (Failed)
	  8 - pdtest_2x1_3_2_8_20_SP (Failed)
	  9 - pdtest_2x2_1_2_8_20_SP (Failed)
	 10 - pdtest_2x2_3_2_8_20_SP (Failed)
	 11 - pdtest_2x3_1_2_8_20_SP (Failed)
	 12 - pdtest_2x3_3_2_8_20_SP (Failed)
	 13 - pdtest_5x1_1_2_8_20_SP (Failed)
	 14 - pdtest_5x1_3_2_8_20_SP (Failed)
	 15 - pdtest_5x2_1_2_8_20_SP (Failed)
	 16 - pdtest_5x2_3_2_8_20_SP (Failed)
	 17 - pdtest_5x3_1_2_8_20_SP (Failed)
	 18 - pdtest_5x3_3_2_8_20_SP (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- superlu_dist.tests.mpich

  :white_check_mark: 1 package built:

- superlu_dist

---

Error logs: `x86_64-darwin`

superlu_dist.tests.mpich
<pre>cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 2 minutes 11 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/lbkni2ik42yc5hic017z8r6h5gn1gy04-bash-5.3p3/bin/bash
[  0%] Generating superlu_dist_config.fh
[  1%] Building C object SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_ienv.c.o
[  1%] Building C object SRC/CMakeFiles/superlu_dist.dir/prec-independent/etree.c.o
[  1%] Built target config_f
[  2%] Building C object SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_colorder.c.o
clang: error: unknown argument: &#x27;-fallow-argument-mismatch&#x27;
clang: error: unknown argument: &#x27;-fallow-argument-mismatch&#x27;
make[2]: *** [SRC/CMakeFiles/superlu_dist.dir/build.make:79: SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_ienv.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [SRC/CMakeFiles/superlu_dist.dir/build.make:93: SRC/CMakeFiles/superlu_dist.dir/prec-independent/etree.c.o] Error 1
clang: error: unknown argument: &#x27;-fallow-argument-mismatch&#x27;
make[2]: *** [SRC/CMakeFiles/superlu_dist.dir/build.make:107: SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_colorder.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1101: SRC/CMakeFiles/superlu_dist.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- superlu_dist.tests.mpich

  :white_check_mark: 1 package built:

- superlu_dist

---

Error logs: `aarch64-darwin`

superlu_dist.tests.mpich
<pre>-- Build files have been written to: /nix/build/nix-4201-405286579/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash
[  0%] Generating superlu_dist_config.fh
[  0%] Building C object SRC/CMakeFiles/superlu_dist.dir/prec-independent/etree.c.o
[  1%] Building C object SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_ienv.c.o
[  1%] Built target config_f
clang: error: unknown argument: &#x27;-fallow-argument-mismatch&#x27;
make[2]: *** [SRC/CMakeFiles/superlu_dist.dir/build.make:93: SRC/CMakeFiles/superlu_dist.dir/prec-independent/etree.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
clang: error: unknown argument: &#x27;-fallow-argument-mismatch&#x27;
[  2%] Building C object SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_colorder.c.o
make[2]: *** [SRC/CMakeFiles/superlu_dist.dir/build.make:79: SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_ienv.c.o] Error 1
clang: error: unknown argument: &#x27;-fallow-argument-mismatch&#x27;
make[2]: *** [SRC/CMakeFiles/superlu_dist.dir/build.make:107: SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_colorder.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1101: SRC/CMakeFiles/superlu_dist.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
