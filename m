From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnet: update 404ing src to use gitlab
Date: Tue, 23 Dec 2025 02:25:59 +0000
Message-ID: <472812.c3684820220@nixpkgs.nixlore.dev>
In-Reply-To: <472812@nixpkgs.nixlore.dev>
References: <472812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472812#issuecomment-3684820220
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472812
- Attribute: `gnet`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).gnet.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/xzzri5m62rr1rmgf67p188kc57xmb7i0-source.drv
building '/nix/store/xzzri5m62rr1rmgf67p188kc57xmb7i0-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://gitlab.gnome.org/api/v4/projects/Archive%2Fgnet/repository/archive.tar.gz?sha=GNET_2_0_8
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100 252750   0 252750   0     0 698422     0  --:--:-- --:--:-- --:--:-- 700138
source> unpacking source archive /build/archive.tar.gz?sha=GNET_2_0_8

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).gnet'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
gnet> install flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash gsettingsschemadir=/nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/share/gsettings-schemas/gnet-2.0.8/glib-2.0/schemas/ install
gnet> Making install in src
gnet> make[1]: Entering directory '/build/source/src'
gnet> make[2]: Entering directory '/build/source/src'
gnet>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib'
gnet>  /nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ../libtool   --mode=install /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c   libgnet-2.0.la '/nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib'
gnet> libtool: install: /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c .libs/libgnet-2.0.so.0.8.0 /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib/libgnet-2.0.so.0.8.0
gnet> libtool: install: (cd /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib && { ln -s -f libgnet-2.0.so.0.8.0 libgnet-2.0.so.0 || { rm -f libgnet-2.0.so.0 && ln -s libgnet-2.0.so.0.8.0 libgnet-2.0.so.0; }; })
gnet> libtool: install: (cd /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib && { ln -s -f libgnet-2.0.so.0.8.0 libgnet-2.0.so || { rm -f libgnet-2.0.so && ln -s libgnet-2.0.so.0.8.0 libgnet-2.0.so; }; })
gnet> libtool: install: /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c .libs/libgnet-2.0.lai /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib/libgnet-2.0.la
gnet> libtool: finish: PATH="/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/0a184ki65w8ra3qmn2qc8clamfjmxdfz-autoconf-2.72/bin:/nix/store/5a4ilq0vh56nxd2zjcc7kr2l22vfnx4m-automake-1.18.1/bin:/nix/store/8q2582rd22xp8jlcg1xn1w219q5lx5xa-patchelf-0.15.2/bin:/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin:/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/bin:/nix/store/q6wgv06q39bfhx2xl8ysc05wi6m2zdss-glibc-2.40-66-bin/bin:/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin:/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/bin:/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin:/nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/bin:/nix/store/kwr2jkqrbf6gsalagrka7gb7yrn71qpi-gettext-0.25.1/bin:/nix/store/6mhypw5m1hbqn2glq4lhrlhbgdczdka5-glib-2.86.1-bin/bin:/nix/store/yacf3wmf7ik4srbihck6b3yjyn8bs8lm-libtool-2.5.4/bin:/nix/store/r4gk1dk0ifkg1md2gfwmdvinxkf9n8yf-gnum4-1.4.20/bin:/nix/store/v01mnw42v9rfmh63430nrg13c9jd469v-file-5.45/bin:/nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin:/nix/store/av4xw9f56xlx5pgv862wabfif6m1yc0a-findutils-4.10.0/bin:/nix/store/20axvl7mgj15m23jgmnq97hx37fgz7bk-diffutils-3.12/bin:/nix/store/drc7kang929jaza6cy9zdx10s4gw1z5p-gnused-4.9/bin:/nix/store/x3zjxxz8m4ki88axp0gn8q8m6bldybba-gnugrep-3.12/bin:/nix/store/y2wdhdcrffp9hnkzk06d178hq3g98jay-gawk-5.3.2/bin:/nix/store/yi3c5karhx764ham5rfwk7iynr8mjf6q-gnutar-1.35/bin:/nix/store/d471xb7sfbah076s8rx02i68zpxc2r5n-gzip-1.14/bin:/nix/store/qm9rxn2sc1vrz91i443rr6f0vxm0zd82-bzip2-1.0.8-bin/bin:/nix/store/3fmzbq9y4m9nk235il7scmvwn8j9zy3p-gnumake-4.4.1/bin:/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin:/nix/store/qrwznp1ikdf0qw05wia2haiwi32ik5n0-patch-2.8/bin:/nix/store/v0rfdwhg6w6i0yb6dbry4srk6pnj3xp0-xz-5.8.1-bin/bin:/nix/store/paj6a1lpzp57hz1djm5bs86b7ci221r0-file-5.45/bin:/sbin" ldconfig -n /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib
gnet> ----------------------------------------------------------------------
gnet> Libraries have been installed in:
gnet>    /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib
gnet> 
gnet> If you ever happen to want to link against installed libraries
gnet> in a given directory, LIBDIR, you must either use libtool, and
gnet> specify the full pathname of the library, or use the '-LLIBDIR'
gnet> flag during linking and do at least one of the following:
gnet>    - add LIBDIR to the 'LD_LIBRARY_PATH' environment variable
gnet>      during execution
gnet>    - add LIBDIR to the 'LD_RUN_PATH' environment variable
gnet>      during linking
gnet>    - use the '-Wl,-rpath -Wl,LIBDIR' linker flag
gnet> 
gnet> See any operating system documentation about shared libraries for
gnet> more information, such as the ld(1) and ld.so(8) manual pages.
gnet> ----------------------------------------------------------------------
gnet>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/include/gnet-2.0'
gnet>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 gnet.h ipv6.h inetaddr.h mcast.h tcp.h unix.h udp.h iochannel.h socks.h md5.h sha.h pack.h uri.h conn.h conn-http.h server.h base64.h '/nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/include/gnet-2.0'
gnet> make[2]: Leaving directory '/build/source/src'
gnet> make[1]: Leaving directory '/build/source/src'
gnet> Making install in examples
gnet> make[1]: Entering directory '/build/source/examples'
gnet> Making install in xmlrpc
gnet> make[2]: Entering directory '/build/source/examples/xmlrpc'
gnet> make[3]: Entering directory '/build/source/examples/xmlrpc'
gnet> make[3]: Nothing to be done for 'install-exec-am'.
gnet> make[3]: Nothing to be done for 'install-data-am'.
gnet> make[3]: Leaving directory '/build/source/examples/xmlrpc'
gnet> make[2]: Leaving directory '/build/source/examples/xmlrpc'
gnet> make[2]: Entering directory '/build/source/examples'
gnet> make[3]: Entering directory '/build/source/examples'
gnet> make[3]: Nothing to be done for 'install-exec-am'.
gnet> make[3]: Nothing to be done for 'install-data-am'.
gnet> make[3]: Leaving directory '/build/source/examples'
gnet> make[2]: Leaving directory '/build/source/examples'
gnet> make[1]: Leaving directory '/build/source/examples'
gnet> Making install in macros
gnet> make[1]: Entering directory '/build/source/macros'
gnet> make[2]: Entering directory '/build/source/macros'
gnet> make[2]: Nothing to be done for 'install-exec-am'.
gnet> make[2]: Nothing to be done for 'install-data-am'.
gnet> make[2]: Leaving directory '/build/source/macros'
gnet> make[1]: Leaving directory '/build/source/macros'
gnet> Making install in tests
gnet> make[1]: Entering directory '/build/source/tests'
gnet> make[2]: Entering directory '/build/source/tests'
gnet> make[3]: Entering directory '/build/source/tests'
gnet> make[3]: Nothing to be done for 'install-exec-am'.
gnet> make[3]: Nothing to be done for 'install-data-am'.
gnet> make[3]: Leaving directory '/build/source/tests'
gnet> make[2]: Leaving directory '/build/source/tests'
gnet> make[1]: Leaving directory '/build/source/tests'
gnet> Making install in doc
gnet> make[1]: Entering directory '/build/source/doc'
gnet> make[2]: Entering directory '/build/source/doc'
gnet> make[2]: Nothing to be done for 'install-exec-am'.
gnet> installfiles=`echo ./html/*`; \
gnet> if test "$installfiles" = './html/*'; \
gnet> then echo '-- Nothing to install' ; \
gnet> else \
gnet>   /nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash /build/source/install-sh -d /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/share/gtk-doc/html/gnet; \
gnet>   for i in $installfiles; do \
gnet>     echo '-- Installing '$i ; \
gnet>     /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 $i /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/share/gtk-doc/html/gnet; \
gnet>   done; \
gnet>   echo '-- Installing ./html/index.sgml' ; \
gnet>   /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ./html/index.sgml /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/share/gtk-doc/html/gnet || :; \
gnet> fi
gnet> -- Nothing to install
gnet> make[2]: Leaving directory '/build/source/doc'
gnet> make[1]: Leaving directory '/build/source/doc'
gnet> make[1]: Entering directory '/build/source'
gnet> make[2]: Entering directory '/build/source'
gnet> make[2]: Nothing to be done for 'install-exec-am'.
gnet>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib/gnet-2.0/include'
gnet>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 gnetconfig.h '/nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib/gnet-2.0/include'
gnet>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/share/aclocal'
gnet>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 gnet-2.0.m4 '/nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/share/aclocal'
gnet>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib/pkgconfig'
gnet>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 gnet-2.0.pc '/nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib/pkgconfig'
gnet> make[2]: Leaving directory '/build/source'
gnet> make[1]: Leaving directory '/build/source'
gnet> Running phase: fixupPhase
gnet> shrinking RPATHs of ELF executables and libraries in /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8
gnet> shrinking /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib/libgnet-2.0.so.0.8.0
gnet> checking for references to /build/ in /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8...
gnet> patching script interpreter paths in /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8
gnet> stripping (with command strip and flags -S -p) in  /nix/store/zvbwbqdkhslb0qir2m2ir6mrig5bkl27-gnet-2.0.8/lib
```
