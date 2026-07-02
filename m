From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Thu, 02 Jul 2026 22:23:21 +0000
Message-ID: <537028.c4870938779@nixpkgs.nixlore.dev>
In-Reply-To: <537028@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#issuecomment-4870938779
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537028`
Commit: `1d16fb66ffee4147e352e336f9498c708596763e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- picolibc

---
### `aarch64-linux`

  :x: 1 package failed to build:

- picolibc

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- picolibc

---

picolibc
<pre>error: executing &#x27;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash&#x27;: Undefined error: 0</pre>

---

picolibc
<pre>error: executing &#x27;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/bash&#x27;: Undefined error: 0</pre>

---

picolibc
<pre>                        ^
../newlib/libc/machine/aarch64/rawmemchr.S:68:2: error: unknown directive
 .size rawmemchr, . - rawmemchr
 ^
[15/1311] Compiling C object newlib/libc/machine/aarch64/libmachine.a.p/setjmp.S.o
FAILED: [code=1] newlib/libc/machine/aarch64/libmachine.a.p/setjmp.S.o
clang -Inewlib/libc/machine/aarch64/libmachine.a.p -Inewlib/libc/machine/aarch64 -I../newlib/libc/machine/aarch64 -Inewlib/libc/tinystdio -I../newlib/libc/tinystdio -Inewlib/libc/locale -I../newlib/libc/locale -I. -I.. -Inewlib/libc/include -I../newlib/libc/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c18 -ffunction-sections -ftls-model=global-dynamic -fno-common -frounding-math -Wno-unsupported-floating-point-opt -fno-builtin-copysignl -Werror=vla -Warray-bounds -Werror=double-promotion -Wno-missing-braces -Wno-return-type -Wno-unused-command-line-argument -Wmissing-prototypes -Wmissing-declarations -Werror=unreachable-code-fallthrough -Werror=implicit-function-declaration -Wold-style-definition -Wno-implicit-int -D_LIBC -U_FORTIFY_SOURCE -fno-stack-protector -fno-builtin -MD -MQ newlib/libc/machine/aarch64/libmachine.a.p/setjmp.S.o -MF newlib/libc/machine/aarch64/libmachine.a.p/setjmp.S.o.d -o newlib/libc/machine/aarch64/libmachine.a.p/setjmp.S.o -c ../newlib/libc/machine/aarch64/setjmp.S
../newlib/libc/machine/aarch64/setjmp.S:48:2: error: unknown directive
 .type setjmp, %function
 ^
../newlib/libc/machine/aarch64/setjmp.S:64:2: error: unknown directive
 .size setjmp, .-setjmp
 ^
../newlib/libc/machine/aarch64/setjmp.S:68:2: error: unknown directive
 .type longjmp, %function
 ^
../newlib/libc/machine/aarch64/setjmp.S:87:2: error: unknown directive
 .size longjmp, .-longjmp
 ^
ninja: build stopped: subcommand failed.</pre>
