From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superlu_dist: fix build with mpich
Date: Tue, 02 Dec 2025 05:53:43 +0000
Message-ID: <466959.c3600299462@nixpkgs.nixlore.dev>
In-Reply-To: <466959@nixpkgs.nixlore.dev>
References: <466959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466959#issuecomment-3600299462
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466959 -p superlu_dist.tests.mpich -p superlu_dist`
Commit: [`359738926978e06bfab34aec92f6e56fde740f95`](https://github.com/NixOS/nixpkgs/commit/359738926978e06bfab34aec92f6e56fde740f95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/359738926978e06bfab34aec92f6e56fde740f95..pull/466959/head))
Merge: [`bff6c375032481a4a3b699b7435d7ab7fe9989b2`](https://github.com/NixOS/nixpkgs/commit/bff6c375032481a4a3b699b7435d7ab7fe9989b2)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/19838906236

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- superlu_dist
- superlu_dist.tests.mpich

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- superlu_dist
- superlu_dist.tests.mpich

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
configurePhase completed in 2 minutes 39 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/lbkni2ik42yc5hic017z8r6h5gn1gy04-bash-5.3p3/bin/bash
[  1%] Building C object SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_ienv.c.o
[  1%] Generating superlu_dist_config.fh
[  1%] Building C object SRC/CMakeFiles/superlu_dist.dir/prec-independent/etree.c.o
[  1%] Built target config_f
[  2%] Building C object SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_colorder.c.o
clang: error: unknown argument: &#x27;-fallow-argument-mismatch&#x27;
make[2]: *** [SRC/CMakeFiles/superlu_dist.dir/build.make:79: SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_ienv.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
clang: error: unknown argument: &#x27;-fallow-argument-mismatch&#x27;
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
<pre>-- Build files have been written to: /nix/build/nix-38101-2142777213/source/build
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
[  2%] Building C object SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_colorder.c.o
make[2]: *** [SRC/CMakeFiles/superlu_dist.dir/build.make:93: SRC/CMakeFiles/superlu_dist.dir/prec-independent/etree.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
clang: error: unknown argument: &#x27;-fallow-argument-mismatch&#x27;
make[2]: *** [SRC/CMakeFiles/superlu_dist.dir/build.make:79: SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_ienv.c.o] Error 1
clang: error: unknown argument: &#x27;-fallow-argument-mismatch&#x27;
make[2]: *** [SRC/CMakeFiles/superlu_dist.dir/build.make:107: SRC/CMakeFiles/superlu_dist.dir/prec-independent/sp_colorder.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1101: SRC/CMakeFiles/superlu_dist.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
