From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: fix build on darwin
Date: Mon, 18 May 2026 18:21:31 +0000
Message-ID: <521648.c4480620433@nixpkgs.nixlore.dev>
In-Reply-To: <521648@nixpkgs.nixlore.dev>
References: <521648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521648#issuecomment-4480620433
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521648`
Commit: `c90287a5fc5870b1f33f2a0259f7c95ab942c90d`

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- casacore
- casacpp
- gnuastro
- kstars
- python313Packages.casatasks
- python313Packages.casatools
- python313Packages.casatools.dist
- python314Packages.casatasks
- python314Packages.casatools
- python314Packages.casatools.dist
- siril
- stellarsolver
- wcslib
- wcslib.man

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- casacore
- casacpp
- python313Packages.casatasks
- python313Packages.casatools
- python313Packages.casatools.dist
- python314Packages.casatasks
- python314Packages.casatools
- python314Packages.casatools.dist

  :white_check_mark: 4 packages built:

- gnuastro
- stellarsolver
- wcslib
- wcslib.man

---

Error logs: `aarch64-darwin`

casacore
<pre>
10495 |       CALL MSNTB1(LOT,JUMP,N,INC,X,WSAVE,WORK,WORK(IW1),WORK(IW2),IER1)
      |                                                                        1
Error: Type mismatch in argument &#x27;dsum&#x27; at (1); passed REAL(4) to REAL(8)
/nix/var/nix/builds/nix-66114-4272442227/source/scimath_f/fftpak.f:10540:72:

10540 |       CALL MSNTF1(LOT,JUMP,N,INC,X,WSAVE,WORK,WORK(IW1),WORK(IW2),IER1)
      |                                                                        1
Error: Type mismatch in argument &#x27;dsum&#x27; at (1); passed REAL(4) to REAL(8)
make[2]: *** [scimath_f/CMakeFiles/casa_scimath_f.dir/build.make:403: scimath_f/CMakeFiles/casa_scimath_f.dir/fftpak.f.o] Error 1
[ 52%] Built target showtableinfo
[ 52%] Linking CXX executable tablefromascii
make[1]: *** [CMakeFiles/Makefile2:10947: scimath_f/CMakeFiles/casa_scimath_f.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
ld: warning: directory not found for option &#x27;-L/nix/store/q87hv65x5q7fclsshw34i7i1nky8ml7x-clang-21.1.8/lib&#x27;
[ 52%] Built target tablefromascii
[ 52%] Linking CXX executable taql
ld: warning: directory not found for option &#x27;-L/nix/store/q87hv65x5q7fclsshw34i7i1nky8ml7x-clang-21.1.8/lib&#x27;
[ 52%] Built target taql
make: *** [Makefile:146: all] Error 2</pre>
