From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware-{unstable}: fix cmake 4 error
Date: Mon, 03 Nov 2025 19:49:28 +0000
Message-ID: <457087.c3482249023@nixpkgs.nixlore.dev>
In-Reply-To: <457087@nixpkgs.nixlore.dev>
References: <457087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457087#issuecomment-3482249023
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457087`
Commit: [`5a3445b59a3cbb0f70dba91eb1344fb925e7795a`](https://github.com/NixOS/nixpkgs/commit/5a3445b59a3cbb0f70dba91eb1344fb925e7795a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a3445b59a3cbb0f70dba91eb1344fb925e7795a..pull/457087/head))
Merge: [`b09f7eafec767021910a9495943b0ff3661cf57a`](https://github.com/NixOS/nixpkgs/commit/b09f7eafec767021910a9495943b0ff3661cf57a)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19046495262

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ath9k-htc-blobless-firmware
- ath9k-htc-blobless-firmware-unstable

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ath9k-htc-blobless-firmware

  :white_check_mark: 1 package built:

- ath9k-htc-blobless-firmware-unstable

---

Error logs: `aarch64-linux`

ath9k-htc-blobless-firmware
<pre>/usr/bin/arch -k       =
/bin/arch              =
/usr/bin/oslevel       =
/usr/convex/getsysinfo =

UNAME_MACHINE = aarch64
UNAME_RELEASE = 6.11.0-1018-azure
UNAME_SYSTEM  = Linux
UNAME_VERSION = #18~24.04.1-Ubuntu SMP Sat Jun 28 04:41:58 UTC 2025
configure: error: cannot guess build type; you must specify one
make: *** [Makefile:141: /build/source/toolchain/build/gmp-5.0.5/.built] Error 1
make: *** Waiting for unfinished jobs....
cat local/patches/binutils.patch local/patches/binutils-elf32-xtensa-sec_cache.patch | patch -p1 -d /build/source/toolchain/dl/binutils-2.23.1
patching file bfd/xtensa-modules.c
patching file include/xtensa-config.h
patching file bfd/elf32-xtensa.c
touch /build/source/toolchain/dl/binutils-2.23.1/.prepared
cat local/patches/gcc.patch | patch -p1 -d /build/source/toolchain/dl/gcc-4.7.4
patching file include/xtensa-config.h
touch /build/source/toolchain/dl/gcc-4.7.4/.prepared</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ath9k-htc-blobless-firmware
- ath9k-htc-blobless-firmware-unstable

---

Error logs: `x86_64-darwin`

ath9k-htc-blobless-firmware
<pre>clang: error: unsupported option &#x27;-print-multi-os-directory&#x27;
clang: error: no input files
if test -n &quot;&quot;; then \
  case &quot;&quot; in \
    /*)    thd=;; \
    *)     thd=/nix/build/nix-16238-3900133857/source/toolchain/inst/include/;; \
  esac; \
  /nix/store/r48xc0431lrq2xaxnwq6f0iwd88373cy-bash-5.3p3/bin/bash /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../mkinstalldirs ${thd}; \
  for h in /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/ansidecl.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/demangle.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/dyn-string.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/fibheap.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/floatformat.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/hashtab.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/libiberty.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/objalloc.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/partition.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/safe-ctype.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/sort.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/splay-tree.h /nix/build/nix-16238-3900133857/source/toolchain/dl/binutils-2.23.1/libiberty/../include/timeval-utils.h; do \
    /nix/store/js4wzwhm6wv09mxv7lb2zrb25x4ai89g-coreutils-9.8/bin/install -c -m 644 $h ${thd}; \
  done; \
fi
make[4]: Entering directory &#x27;/nix/build/nix-16238-3900133857/source/toolchain/build/binutils-2.23.1/libiberty/testsuite&#x27;
make[4]: Nothing to be done for &#x27;install&#x27;.
make[4]: Leaving directory &#x27;/nix/build/nix-16238-3900133857/source/toolchain/build/binutils-2.23.1/libiberty/testsuite&#x27;
make[3]: Leaving directory &#x27;/nix/build/nix-16238-3900133857/source/toolchain/build/binutils-2.23.1/libiberty&#x27;
make[2]: Nothing to be done for &#x27;install-target&#x27;.
make[2]: Leaving directory &#x27;/nix/build/nix-16238-3900133857/source/toolchain/build/binutils-2.23.1&#x27;
make[1]: Leaving directory &#x27;/nix/build/nix-16238-3900133857/source/toolchain/build/binutils-2.23.1&#x27;
touch /nix/build/nix-16238-3900133857/source/toolchain/build/binutils-2.23.1/.built</pre>

ath9k-htc-blobless-firmware-unstable
<pre>
+-------------------------------------------------------------+
| CAUTION:                                                    |
|                                                             |
| If you have not already run &quot;make check&quot;, then we strongly  |
| recommend you do so.                                        |
|                                                             |
| GMP has been carefully tested by its authors, but compilers |
| are all too often released with serious bugs.  GMP tends to |
| explore interesting corners in compilers and has hit bugs   |
| on quite a few occasions.                                   |
|                                                             |
+-------------------------------------------------------------+

make[5]: Leaving directory &#x27;/nix/build/nix-16238-3900133858/source/toolchain/build/gmp-6.2.0&#x27;
make[4]: Leaving directory &#x27;/nix/build/nix-16238-3900133858/source/toolchain/build/gmp-6.2.0&#x27;
make[3]: Leaving directory &#x27;/nix/build/nix-16238-3900133858/source/toolchain/build/gmp-6.2.0&#x27;
make[2]: Leaving directory &#x27;/nix/build/nix-16238-3900133858/source/toolchain/build/gmp-6.2.0&#x27;
make[1]: Leaving directory &#x27;/nix/build/nix-16238-3900133858/source/toolchain/build/gmp-6.2.0&#x27;
touch /nix/build/nix-16238-3900133858/source/toolchain/build/gmp-6.2.0/.built</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ath9k-htc-blobless-firmware
- ath9k-htc-blobless-firmware-unstable

---

Error logs: `aarch64-darwin`

ath9k-htc-blobless-firmware
<pre>checking for a BSD-compatible install... /nix/store/xpxisjpwldh5f8y8xniizja9fxvbsqln-coreutils-9.8/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/xpxisjpwldh5f8y8xniizja9fxvbsqln-coreutils-9.8/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking ABI=standard
checking whether clang is gcc... yes
checking compiler clang -O2 -pedantic -fomit-frame-pointer ... no, long long reliability test 1
configure: error: could not find a working compiler, see config.log for details
make: *** [Makefile:141: /nix/build/nix-7279-3472714440/source/toolchain/build/gmp-5.0.5/.built] Error 1
make: *** Waiting for unfinished jobs....
cat local/patches/binutils.patch local/patches/binutils-elf32-xtensa-sec_cache.patch | patch -p1 -d /nix/build/nix-7279-3472714440/source/toolchain/dl/binutils-2.23.1
patching file bfd/xtensa-modules.c
patching file include/xtensa-config.h
patching file bfd/elf32-xtensa.c
touch /nix/build/nix-7279-3472714440/source/toolchain/dl/binutils-2.23.1/.prepared
cat local/patches/gcc.patch | patch -p1 -d /nix/build/nix-7279-3472714440/source/toolchain/dl/gcc-4.7.4
patching file include/xtensa-config.h
touch /nix/build/nix-7279-3472714440/source/toolchain/dl/gcc-4.7.4/.prepared</pre>

ath9k-htc-blobless-firmware-unstable
<pre>configure: updating cache ./config.cache
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: executing libtool commands
config.status: executing default-1 commands
config.status: executing default commands
config.status: creating Makefile
config.status: creating doc/Makefile
config.status: creating bfd-in3.h
config.status: creating po/Makefile.in
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing default-1 commands
config.status: executing bfd_stdint.h commands
config.status: executing default commands
make[2]: Leaving directory &#x27;/nix/build/nix-7279-3472714441/source/toolchain/build/binutils-2.35&#x27;
make[1]: *** [Makefile:882: all] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-7279-3472714441/source/toolchain/build/binutils-2.35&#x27;
make: *** [Makefile:150: /nix/build/nix-7279-3472714441/source/toolchain/build/binutils-2.35/.built] Error 2</pre>
