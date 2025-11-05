From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clblas: fix build with cmake4, fix build on darwin
Date: Wed, 05 Nov 2025 09:46:38 +0000
Message-ID: <458760.c3490206388@nixpkgs.nixlore.dev>
In-Reply-To: <458760@nixpkgs.nixlore.dev>
References: <458760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458760#issuecomment-3490206388
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458760`
Commit: [`41fbabea29bc3cf57afd4e9a0802abbeb7e61994`](https://github.com/NixOS/nixpkgs/commit/41fbabea29bc3cf57afd4e9a0802abbeb7e61994) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41fbabea29bc3cf57afd4e9a0802abbeb7e61994..pull/458760/head))
Merge: [`1f1cb6b5edb7a12c1a756260db83157cdc769888`](https://github.com/NixOS/nixpkgs/commit/1f1cb6b5edb7a12c1a756260db83157cdc769888)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19097505029

---
### `x86_64-linux`

  :x: 1 package failed to build:

- clmagma

  :white_check_mark: 1 package built:

- clblas

---

Error logs: `x86_64-linux`

clmagma
<pre>Warning: Unused dummy argument &#x27;ilo&#x27; at (1) [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gfortran/Error-and-Warning-Options.html#index-Wunused-dummy-argument-Wunused-dummy-argument8;;]
ssyt21.f:303:9:

  303 |       IF( ANORM.GT.WNORM ) THEN
      |         ^
Warning: &#x27;wnorm&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
ssyt21.f:149:55:

  149 |       REAL               ANORM, ULP, UNFL, VSAVE, WNORM
      |                                                       ^
note: &#x27;wnorm&#x27; was declared here
gfortran -fPIC -O3 -DADD_ -Wall -I/nix/store/m056xphljsfwwww6j33a2j5a0igccz91-clblas-2.12/include -I../../include -I../../control -c sort01.f -o sort01.o
gfortran -fPIC -O3 -DADD_ -Wall -I/nix/store/m056xphljsfwwww6j33a2j5a0igccz91-clblas-2.12/include -I../../include -I../../control -c sqrt02.f -o sqrt02.o
gfortran -fPIC -O3 -DADD_ -Wall -I/nix/store/m056xphljsfwwww6j33a2j5a0igccz91-clblas-2.12/include -I../../include -I../../control -c slarfy.f -o slarfy.o
gfortran -fPIC -O3 -DADD_ -Wall -I/nix/store/m056xphljsfwwww6j33a2j5a0igccz91-clblas-2.12/include -I../../include -I../../control -c sstt21.f -o sstt21.o
ar cr liblapacktest.a zbdt01.o zget22.o zhet21.o zhst01.o zunt01.o zqrt02.o zlarfy.o zstt21.o cbdt01.o cget22.o chet21.o chst01.o cunt01.o cqrt02.o clarfy.o cstt21.o dbdt01.o dget22.o dsyt21.o dhst01.o dort01.o dqrt02.o dlarfy.o dstt21.o sbdt01.o sget22.o ssyt21.o shst01.o sort01.o sqrt02.o slarfy.o sstt21.o
ranlib liblapacktest.a
make[2]: Leaving directory &#x27;/build/clmagma-1.3.0/testing/lin&#x27;
make[1]: Leaving directory &#x27;/build/clmagma-1.3.0/testing&#x27;
make: *** [Makefile:32: test] Error 2</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clblas

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clblas

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clblas
