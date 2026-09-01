From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gccNGPackages_16: Init
Date: Tue, 01 Sep 2026 16:02:45 +0000
Message-ID: <557254.c5496770124@nixpkgs.nixlore.dev>
In-Reply-To: <557254@nixpkgs.nixlore.dev>
References: <557254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557254#issuecomment-5496770124
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557254`
Commit: `944ea8d33e53730259bd3f1de42e090f3791d5dd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gccNGPackages_16.libquadmath

  :white_check_mark: 41 packages built:

- gccNGPackages.gcc (gccNGPackages_15.gcc)
- gccNGPackages.gcc-unwrapped (gccNGPackages_15.gcc-unwrapped)
- gccNGPackages.gccNoLibgcc (gccNGPackages_15.gccNoLibgcc)
- gccNGPackages.gccWithLibatomic (gccNGPackages_15.gccWithLibatomic)
- gccNGPackages.gccWithLibc (gccNGPackages_15.gccWithLibc)
- gccNGPackages.gccWithLibcAndBasicLibgcc (gccNGPackages_15.gccWithLibcAndBasicLibgcc)
- gccNGPackages.gccWithLibgcc (gccNGPackages.gccWithLibgccNoCxx, gccNGPackages_15.gccWithLibgcc, gccNGPackages_15.gccWithLibgccNoCxx)
- gccNGPackages.gccWithLibssp (gccNGPackages_15.gccWithLibssp)
- gccNGPackages.gfortran (gccNGPackages_15.gfortran)
- gccNGPackages.gfortran-unwrapped (gccNGPackages_15.gfortran-unwrapped)
- gccNGPackages.gfortranNoLibgfortran (gccNGPackages_15.gfortranNoLibgfortran)
- gccNGPackages.libatomic (gccNGPackages_15.libatomic)
- gccNGPackages.libgcc (gccNGPackages.libgcc-libc, gccNGPackages_15.libgcc, gccNGPackages_15.libgcc-libc)
- gccNGPackages.libgcc-no-libc (gccNGPackages_15.libgcc-no-libc)
- gccNGPackages.libgfortran (gccNGPackages_15.libgfortran)
- gccNGPackages.libgomp (gccNGPackages_15.libgomp)
- gccNGPackages.libsanitizer (gccNGPackages_15.libsanitizer)
- gccNGPackages.libssp (gccNGPackages_15.libssp)
- gccNGPackages.libstdcxx (gccNGPackages_15.libstdcxx)
- gccNGPackages.stdenv (gccNGPackages_15.stdenv)
- gccNGPackages_16.gcc
- gccNGPackages_16.gcc-unwrapped
- gccNGPackages_16.gccNoLibgcc
- gccNGPackages_16.gccWithLibatomic
- gccNGPackages_16.gccWithLibc
- gccNGPackages_16.gccWithLibcAndBasicLibgcc
- gccNGPackages_16.gccWithLibgcc (gccNGPackages_16.gccWithLibgccNoCxx)
- gccNGPackages_16.gccWithLibssp
- gccNGPackages_16.gfortran
- gccNGPackages_16.gfortran-unwrapped
- gccNGPackages_16.gfortranNoLibgfortran
- gccNGPackages_16.libatomic
- gccNGPackages_16.libgcc (gccNGPackages_16.libgcc-libc)
- gccNGPackages_16.libgcc-no-libc
- gccNGPackages_16.libgfortran
- gccNGPackages_16.libgomp
- gccNGPackages_16.libiberty
- gccNGPackages_16.libsanitizer
- gccNGPackages_16.libssp
- gccNGPackages_16.libstdcxx
- gccNGPackages_16.stdenv

---

gccNGPackages_16.libquadmath
<pre>/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath  -I ../libquadmath-src-16.2.0/libquadmath/../include  -fcf-protection -mshstk -g -O2 -c -o math/csinq.lo ../libquadmath-src-16.2.0/libquadmath/math/csinq.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath -I ../libquadmath-src-16.2.0/libquadmath/../include -fcf-protection -mshstk -g -O2 -c ../libquadmath-src-16.2.0/libquadmath/math/csinq.c  -fPIC -DPIC -o math/.libs/csinq.o
/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath  -I ../libquadmath-src-16.2.0/libquadmath/../include  -fcf-protection -mshstk -g -O2 -c -o math/csinhq.lo ../libquadmath-src-16.2.0/libquadmath/math/csinhq.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath -I ../libquadmath-src-16.2.0/libquadmath/../include -fcf-protection -mshstk -g -O2 -c ../libquadmath-src-16.2.0/libquadmath/math/csinhq.c  -fPIC -DPIC -o math/.libs/csinhq.o
/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath  -I ../libquadmath-src-16.2.0/libquadmath/../include  -fcf-protection -mshstk -g -O2 -c -o math/csqrtq.lo ../libquadmath-src-16.2.0/libquadmath/math/csqrtq.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath -I ../libquadmath-src-16.2.0/libquadmath/../include -fcf-protection -mshstk -g -O2 -c ../libquadmath-src-16.2.0/libquadmath/math/csqrtq.c  -fPIC -DPIC -o math/.libs/csqrtq.o
/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath  -I ../libquadmath-src-16.2.0/libquadmath/../include  -fcf-protection -mshstk -g -O2 -c -o math/ctanq.lo ../libquadmath-src-16.2.0/libquadmath/math/ctanq.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath -I ../libquadmath-src-16.2.0/libquadmath/../include -fcf-protection -mshstk -g -O2 -c ../libquadmath-src-16.2.0/libquadmath/math/ctanq.c  -fPIC -DPIC -o math/.libs/ctanq.o
/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath  -I ../libquadmath-src-16.2.0/libquadmath/../include  -fcf-protection -mshstk -g -O2 -c -o math/ctanhq.lo ../libquadmath-src-16.2.0/libquadmath/math/ctanhq.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath -I ../libquadmath-src-16.2.0/libquadmath/../include -fcf-protection -mshstk -g -O2 -c ../libquadmath-src-16.2.0/libquadmath/math/ctanhq.c  -fPIC -DPIC -o math/.libs/ctanhq.o
/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath  -I ../libquadmath-src-16.2.0/libquadmath/../include  -fcf-protection -mshstk -g -O2 -c -o printf/addmul_1.lo ../libquadmath-src-16.2.0/libquadmath/printf/addmul_1.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../libquadmath-src-16.2.0/libquadmath -I ../libquadmath-src-16.2.0/libquadmath/../include -fcf-protection -mshstk -g -O2 -c ../libquadmath-src-16.2.0/libquadmath/printf/addmul_1.c  -fPIC -DPIC -o printf/.libs/addmul_1.o
In file included from ../libquadmath-src-16.2.0/libquadmath/printf/addmul_1.c:26:
../libquadmath-src-16.2.0/libquadmath/printf/gmp-impl.h:71:10: fatal error: longlong.h: No such file or directory
   71 | #include &quot;longlong.h&quot;
      |          ^~~~~~~~~~~~
compilation terminated.
make[1]: *** [Makefile:987: printf/addmul_1.lo] Error 1
make[1]: Leaving directory &#x27;/build/build&#x27;
make: *** [Makefile:584: all] Error 2</pre>
