From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.pcov: drop patch
Date: Wed, 31 Dec 2025 15:41:07 +0000
Message-ID: <475632.c3702409992@nixpkgs.nixlore.dev>
In-Reply-To: <475632@nixpkgs.nixlore.dev>
References: <475632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475632#issuecomment-3702409992
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475632
- Attribute: `phpExtensions.pcov`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; phpExtensions.pcov.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/2b6fi83mxyr5b3axd5km054sq2s4qb4d-source.drv
building '/nix/store/2b6fi83mxyr5b3axd5km054sq2s4qb4d-source.drv'...
structuredAttrs is enabled

trying https://github.com/krakjoe/pcov/archive/refs/tags/v1.0.12.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 30648   0 30648   0     0 70573     0  --:--:-- --:--:-- --:--:-- 70573
unpacking source archive /build/download.tar.gz
/nix/store/ync4d3cmvr058bbqc72kn3nnvjb5zhw1-source

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).phpExtensions.pcov'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
php-pcov> checking whether to enable php coverage support... yes, shared
php-pcov> checking PHP version...
php-pcov> Configuring libtool
php-pcov> checking for a sed that does not truncate output... /nix/store/k06ssckzrzn9jjvvs4n62m6567zmbx6x-gnused-4.9/bin/sed
php-pcov> checking for ld used by gcc... ld
php-pcov> checking if the linker (ld) is GNU ld... yes
php-pcov> checking for ld option to reload object files... -r
php-pcov> checking for BSD-compatible nm... nm
php-pcov> checking whether ln -s works... yes
php-pcov> checking how to recognize dependent libraries... (cached) pass_all
php-pcov> ./configure: line 5946: /usr/bin/file: No such file or directory
php-pcov> checking for stdio.h... yes
php-pcov> checking for stdlib.h... yes
php-pcov> checking for string.h... yes
php-pcov> checking for inttypes.h... yes
php-pcov> checking for stdint.h... yes
php-pcov> checking for strings.h... yes
php-pcov> checking for sys/stat.h... yes
php-pcov> checking for sys/types.h... yes
php-pcov> checking for unistd.h... yes
php-pcov> checking for dlfcn.h... yes
php-pcov> checking the maximum length of command line arguments... 1572864
php-pcov> checking command to parse nm output from gcc object... ok
php-pcov> checking for objdir... .libs
php-pcov> checking for ar... ar
php-pcov> checking for ranlib... ranlib
php-pcov> checking for strip... strip
php-pcov> checking if gcc supports -fno-rtti -fno-exceptions... no
php-pcov> checking for gcc option to produce PIC... -fPIC
php-pcov> checking if gcc PIC flag -fPIC works... yes
php-pcov> checking if gcc static flag -static works... no
php-pcov> checking if gcc supports -c -o file.o... yes
php-pcov> checking whether the gcc linker (ld) supports shared libraries... yes
php-pcov> checking whether -lc should be explicitly linked in... no
php-pcov> checking dynamic linker characteristics... GNU/Linux ld.so
php-pcov> checking how to hardcode library paths into programs... immediate
php-pcov> checking whether stripping libraries is possible... yes
php-pcov> checking if libtool supports shared libraries... yes
php-pcov> checking whether to build shared libraries... yes
php-pcov> checking whether to build static libraries... no
php-pcov> 
php-pcov> creating libtool
php-pcov> appending configuration tag "CXX" to libtool
php-pcov> checking whether the g++ linker (ld) supports shared libraries... yes
php-pcov> checking for g++ option to produce PIC...
php-pcov> checking if g++ static flag  works... yes
php-pcov> checking if g++ supports -c -o file.o... yes
php-pcov> checking whether the g++ linker (ld) supports shared libraries... yes
php-pcov> checking dynamic linker characteristics... GNU/Linux ld.so
php-pcov> (cached) (cached) checking how to hardcode library paths into programs... unsupported
php-pcov> 
php-pcov> Generating files
php-pcov> configure: creating build directories
php-pcov> configure: creating Makefile
php-pcov> configure: patching config.h.in
php-pcov> configure: creating ./config.status
php-pcov> config.status: creating config.h
php-pcov> Running phase: buildPhase
php-pcov> build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash EXTENSION_DIR=\$\(out\)/lib/php/extensions
php-pcov> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash /build/source/libtool --tag=CC --mode=compile gcc -I. -I/build/source -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/main -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/TSRM -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/Zend -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/ext -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -DZEND_COMPILE_DL_EXT=1 -c /build/source/pcov.c -o pcov.lo  -MMD -MF pcov.dep -MT pcov.lo
php-pcov> mkdir .libs
php-pcov>  gcc -I. -I/build/source -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/main -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/TSRM -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/Zend -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/ext -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -DZEND_COMPILE_DL_EXT=1 -c /build/source/pcov.c -MMD -MF pcov.dep -MT pcov.lo  -fPIC -DPIC -o .libs/pcov.o
php-pcov> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash /build/source/libtool --tag=CC --mode=link gcc -shared -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/main -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/TSRM -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/Zend -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/ext -I/nix/store/sxa2f3qpmgdnbib2kin6af9in7cdm8lg-php-8.4.16-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE    -o pcov.la -export-dynamic -avoid-version -prefer-pic -module -rpath /build/source/modules  pcov.lo
php-pcov> gcc -shared  .libs/pcov.o   -Wl,-soname -Wl,pcov.so -o .libs/pcov.so
php-pcov> creating pcov.la
php-pcov> (cd .libs && rm -f pcov.la && ln -s ../pcov.la pcov.la)
php-pcov> /nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash /build/source/libtool --tag=CC --mode=install cp ./pcov.la /build/source/modules
php-pcov> cp ./.libs/pcov.so /build/source/modules/pcov.so
php-pcov> cp ./.libs/pcov.lai /build/source/modules/pcov.la
php-pcov> PATH="$PATH:/sbin" ldconfig -n /build/source/modules
php-pcov> ----------------------------------------------------------------------
php-pcov> Libraries have been installed in:
php-pcov>    /build/source/modules
php-pcov> 
php-pcov> If you ever happen to want to link against installed libraries
php-pcov> in a given directory, LIBDIR, you must either use libtool, and
php-pcov> specify the full pathname of the library, or use the `-LLIBDIR'
php-pcov> flag during linking and do at least one of the following:
php-pcov>    - add LIBDIR to the `LD_LIBRARY_PATH' environment variable
php-pcov>      during execution
php-pcov>    - add LIBDIR to the `LD_RUN_PATH' environment variable
php-pcov>      during linking
php-pcov>    - use the `-Wl,--rpath -Wl,LIBDIR' linker flag
php-pcov> 
php-pcov> See any operating system documentation about shared libraries for
php-pcov> more information, such as the ld(1) and ld.so(8) manual pages.
php-pcov> ----------------------------------------------------------------------
php-pcov> 
php-pcov> Build complete.
php-pcov> Don't forget to run 'make test'.
php-pcov> 
php-pcov> Running phase: installPhase
php-pcov> install flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash EXTENSION_DIR=\$\(out\)/lib/php/extensions install
php-pcov> Installing shared extensions:     /nix/store/527c96zzjjggg425qnag5gik66nz2lzx-php-pcov-1.0.12/lib/php/extensions/
php-pcov> Running phase: fixupPhase
php-pcov> shrinking RPATHs of ELF executables and libraries in /nix/store/527c96zzjjggg425qnag5gik66nz2lzx-php-pcov-1.0.12
php-pcov> shrinking /nix/store/527c96zzjjggg425qnag5gik66nz2lzx-php-pcov-1.0.12/lib/php/extensions/pcov.so
php-pcov> checking for references to /build/ in /nix/store/527c96zzjjggg425qnag5gik66nz2lzx-php-pcov-1.0.12...
php-pcov> patching script interpreter paths in /nix/store/527c96zzjjggg425qnag5gik66nz2lzx-php-pcov-1.0.12
php-pcov> stripping (with command strip and flags -S -p) in  /nix/store/527c96zzjjggg425qnag5gik66nz2lzx-php-pcov-1.0.12/lib
```
