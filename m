From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: alttab
Date: Sun, 20 Sep 2026 16:36:20 +0000
Message-ID: <565285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565285
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A alttab

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345889714

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/bld44plf25ss00ri02622gbwgqknd2ll-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: no obvious need to run autopoint
autoreconf: running: aclocal 
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: configure.ac: no need to run autopoint (confirmed)
autoreconf: running: /nix/store/lgw4zpmb69mw67p95i37b8q0zpc3qgff-autoconf-2.73/bin/autoconf
autoreconf: running: /nix/store/lgw4zpmb69mw67p95i37b8q0zpc3qgff-autoconf-2.73/bin/autoheader
autoreconf: running: automake --add-missing --copy --no-force
autoreconf: configure.ac: not running make: --make not given
autoreconf: Leaving directory '.'
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/lb6nd0iyy9x0bm7yfx2fkw0wbjllg4ic-bash-5.3p15/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/9kz7pis8f7ylz5iiaqvp1qa9ygsnvfqd-alttab-1.8.0
checking for a BSD-compatible install... /nix/store/bv38kxd78jkqh1qwj30a8fl9z97m5pb8-coreutils-9.11/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/bv38kxd78jkqh1qwj30a8fl9z97m5pb8-coreutils-9.11/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID '360' is supported by ustar format... yes
checking whether GID '350' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C23 features... -std=gnu23
checking whether clang -std=gnu23 understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of clang -std=gnu23... none
checking pkg-config is at least version 0.9.0... yes
checking for x11... yes
checking for xft... yes
checking for xrender... yes
checking for xrandr... yes
checking for libpng... yes
checking for xpm... yes
checking for standalone fts library... no
configure: libfts or musl-fts not found. Assuming that fts functions are included in libc.
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for uthash.h... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating doc/Makefile
config.status: creating test/Makefile
config.status: creating config.h
config.status: executing depfiles commands
Running phase: buildPhase
build flags: -j8 SHELL=/nix/store/lb6nd0iyy9x0bm7yfx2fkw0wbjllg4ic-bash-5.3p15/bin/bash
(CDPATH="${ZSH_VERSION+.}:" && cd . && /nix/store/lb6nd0iyy9x0bm7yfx2fkw0wbjllg4ic-bash-5.3p15/bin/bash '/nix/var/nix/builds/nix-50753-629754834/source/missing' autoheader)
rm -f stamp-h1
touch config.h.in
rm -f stamp-h1
cd . && /nix/store/lb6nd0iyy9x0bm7yfx2fkw0wbjllg4ic-bash-5.3p15/bin/bash ./config.status config.h
config.status: creating config.h
config.status: config.h is unchanged
make  all-recursive
make[1]: Entering directory '/nix/var/nix/builds/nix-50753-629754834/source'
Making all in src
make[2]: Entering directory '/nix/var/nix/builds/nix-50753-629754834/source/src'
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2 -c -o alttab.o alttab.c
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2 -c -o gui.o gui.c
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2 -c -o win.o win.c
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2 -c -o x.o x.c
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2 -c -o rp.o rp.c
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2 -c -o util.o util.c
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2 -c -o ewmh.o ewmh.c
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2 -c -o icon.o icon.c
[1mutil.c:333:13: [0m[0;1;35mwarning: [0m[1mtaking the absolute value of unsigned type 'unsigned int' has no effect [-Wabsolute-value][0m
  333 |         [0;34mif[0m (abs(dstWscal - dstW) <= [0;32m1[0m)  [0;33m// suppress rounding errors[0m
      | [0;1;32m            ^
[0m[1mutil.c:333:13: [0m[0;1;36mnote: [0mremove the call to 'abs' since unsigned values cannot be negative[0m
  333 |         [0;34mif[0m (abs(dstWscal - dstW) <= [0;32m1[0m)  [0;33m// suppress rounding errors[0m
      | [0;1;32m            ^~~
[0m[1mutil.c:342:13: [0m[0;1;35mwarning: [0m[1mtaking the absolute value of unsigned type 'unsigned int' has no effect [-Wabsolute-value][0m
  342 |         [0;34mif[0m (abs(dstHscal - dstH) <= [0;32m1[0m)[0m
      | [0;1;32m            ^
[0m[1mutil.c:342:13: [0m[0;1;36mnote: [0mremove the call to 'abs' since unsigned values cannot be negative[0m
  342 |         [0;34mif[0m (abs(dstHscal - dstH) <= [0;32m1[0m)[0m
      | [0;1;32m            ^~~
[0m[1malttab.c:491:37: [0m[0;1;35mwarning: [0m[1madding 'int' to a string does not append to the string [-Wstring-plus-int][0m
  491 |             g.option_font = DEFFONT + [0;32m4[0m;[0m
      | [0;1;32m                            ~~~~~~~~^~~
[0m[1malttab.c:491:37: [0m[0;1;36mnote: [0muse array indexing to silence this warning[0m
  491 |             g.option_font = DEFFONT + [0;32m4[0m;[0m
      | [0;1;32m                                    ^  
[0m      | [0;32m                            &       [  ]
[0m[1malttab.c:494:33: [0m[0;1;35mwarning: [0m[1madding 'int' to a string does not append to the string [-Wstring-plus-int][0m
  494 |         g.option_font = DEFFONT + [0;32m4[0m;[0m
      | [0;1;32m                        ~~~~~~~~^~~
[0m[1malttab.c:494:33: [0m[0;1;36mnote: [0muse array indexing to silence this warning[0m
  494 |         g.option_font = DEFFONT + [0;32m4[0m;[0m
      | [0;1;32m                                ^  
[0m      | [0;32m                        &       [  ]
[0m[1malttab.c:599:14: [0m[0;1;35mwarning: [0m[1mif statement has empty body [-Wempty-body][0m
  599 |     [0;34mif[0m (hnd) ;;                 [0;33m// make -Wunused happy[0m
      | [0;1;32m             ^
[0m[1malttab.c:599:14: [0m[0;1;36mnote: [0mput the semicolon on a separate line to silence this warning[0m
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2 -c -o pngd.o pngd.c
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2 -c -o randr.o randr.c
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..    -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2 -c -o autil.o autil.c
3 warnings generated.
2 warnings generated.
clang -std=gnu23 -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/pf65h73niz5yxcrn5yzm8nsi1y2gzjk3-libxft-2.3.9-dev/include -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/n5m8b9wf6g55z7lmzqcvb3amspsk2vf3-libxrender-0.9.12-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/4vb3ngk51rrlaiqibizapx61givzgswk-libxrandr-1.5.5-dev/include -I/nix/store/xwnynkvdcwnc1h00ax3zayngvfcw0h7a-libpng-apng-1.6.58-dev/include/libpng16  -I/nix/store/wl81ddgpf0ng6rll4x93slcqwnxzwg2w-libx11-1.8.13-dev/include -I/nix/store/mqyaq13d0h4c8hia4bjgpn02by26nb8q-xorgproto-2025.1/include -I/nix/store/qmsx3m3863xaf7xz2rphzq43as92h848-libxpm-3.5.19-dev/include -Wall -g -O2   -o alttab alttab.o gui.o win.o x.o rp.o util.o ewmh.o icon.o pngd.o randr.o autil.o  -L/nix/store/grm3mm24sgjxx6db58hmfwzy12m93gbl-libx11-1.8.13/lib -lX11 -L/nix/store/7fg6lx9g72p2n8mkdg40zdi7151k0lzh-libxft-2.3.9/lib -lXft -L/nix/store/grm3mm24sgjxx6db58hmfwzy12m93gbl-libx11-1.8.13/lib -L/nix/store/0nlgpkv7q4z33y3ym3b3pd61w0wrwqis-libxrender-0.9.12/lib -lXrender -lX11 -L/nix/store/lni4knlfp7c3lhznnmddb06ka28vp5dq-libxrandr-1.5.5/lib -lXrandr -L/nix/store/rjwrpb68xdb0rw9vp742rw7fa713jgnd-libpng-apng-1.6.58/lib -lpng16  -L/nix/store/grm3mm24sgjxx6db58hmfwzy12m93gbl-libx11-1.8.13/lib -L/nix/store/y4g8c164qxyzp122h38l08k7shw4i04g-libxpm-3.5.19/lib -lXpm -lX11
make[2]: Leaving directory '/nix/var/nix/builds/nix-50753-629754834/source/src'
Making all in doc
make[2]: Entering directory '/nix/var/nix/builds/nix-50753-629754834/source/doc'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/nix/var/nix/builds/nix-50753-629754834/source/doc'
Making all in test
make[2]: Entering directory '/nix/var/nix/builds/nix-50753-629754834/source/test'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/nix/var/nix/builds/nix-50753-629754834/source/test'
make[2]: Entering directory '/nix/var/nix/builds/nix-50753-629754834/source'
make[2]: Leaving directory '/nix/var/nix/builds/nix-50753-629754834/source'
make[1]: Leaving directory '/nix/var/nix/builds/nix-50753-629754834/source'
Running phase: checkPhase
check flags: -j8 SHELL=/nix/store/lb6nd0iyy9x0bm7yfx2fkw0wbjllg4ic-bash-5.3p15/bin/bash VERBOSE=y check
Making check in src
make[1]: Entering directory '/nix/var/nix/builds/nix-50753-629754834/source/src'
make[1]: Nothing to be done for 'check'.
make[1]: Leaving directory '/nix/var/nix/builds/nix-50753-629754834/source/src'
Making check in doc
make[1]: Entering directory '/nix/var/nix/builds/nix-50753-629754834/source/doc'
make[1]: Nothing to be done for 'check'.
make[1]: Leaving directory '/nix/var/nix/builds/nix-50753-629754834/source/doc'
Making check in test
make[1]: Entering directory '/nix/var/nix/builds/nix-50753-629754834/source/test'
make  check-TESTS
make[2]: Entering directory '/nix/var/nix/builds/nix-50753-629754834/source/test'
make[3]: Entering directory '/nix/var/nix/builds/nix-50753-629754834/source/test'
[0;35mERROR[m: run-in-xvfb.test - too few tests run (expected 3, got 0)
[0;35mERROR[m: run-in-xvfb.test - exited with status 1
=======================================
   alttab 1.8.0: test/test-suite.log
=======================================

# TOTAL: 2
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 2

System information (uname -a): Darwin 25.6.0 Darwin Kernel Version 25.6.0: Sat Jul 11 15:24:35 PDT 2026; root:xnu-12377.161.13~4/RELEASE_ARM64_T8103 arm64 arm

.. contents:: :depth: 2

ERROR: run-in-xvfb
==================

1..3
./run-in-xvfb.test: line 53: sudo: command not found
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
xprop:  unable to open display ':200'
Can't recognize Xvfb in 5 seconds. Bail out!
./run-in-xvfb.test: line 69: 53924 Killed: 9               Xvfb :200 -ac
ERROR: run-in-xvfb.test - too few tests run (expected 3, got 0)
ERROR: run-in-xvfb.test - exited with status 1

[0;31m============================================================================[m
[0;31mTestsuite summary for alttab 1.8.0[m
[0;31m============================================================================[m
[1m# TOTAL: 2[m
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
[0;35m# ERROR: 2[m
[0;31m============================================================================[m
[0;31mSee test/test-suite.log for debugging.[m
[0;31m============================================================================[m
make[3]: *** [Makefile:494: test-suite.log] Error 1
make[3]: Leaving directory '/nix/var/nix/builds/nix-50753-629754834/source/test'
make[2]: *** [Makefile:629: check-TESTS] Error 2
make[2]: Leaving directory '/nix/var/nix/builds/nix-50753-629754834/source/test'
make[1]: *** [Makefile:694: check-am] Error 2
make[1]: Leaving directory '/nix/var/nix/builds/nix-50753-629754834/source/test'
make: *** [Makefile:374: check-recursive] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/zk79px3awmq1lhqg1p0i5c3ny0cw8sy7-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565285
