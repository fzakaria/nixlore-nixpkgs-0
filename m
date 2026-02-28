From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sat, 28 Feb 2026 18:32:42 +0000
Message-ID: <464258.c3977548313@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3977548313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/d5mxffrar52v2mi0nj0zcgskz89x1xmk-rollo-cups-driver-1.8.4.tar.gz
source root is rollo-cups-driver-1.8.4
setting SOURCE_DATE_EPOCH to timestamp 1718644355 of file "rollo-cups-driver-1.8.4/rollo-x1038.ppd"
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/3zrx6av2d1141igkcn8477cvbfqpcmcf-bash-5.3p9/bin/sh"
configure flags: --prefix=/nix/store/kr21imc5ggxqnl1i7fz333gx3blvkvk6-rollo-printer-1.8.4
checking build system type... aarch64-apple-darwin24.6.0
checking host system type... aarch64-apple-darwin24.6.0
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking for rm... /nix/store/chdj76m79c3lbwdn6bflwlqa2n2igx02-coreutils-9.10/bin/rm
checking for install-sh script... using /nix/var/nix/builds/nix-51712-1521736310/rollo-cups-driver-1.8.4/install-sh
checking for pkg-config... no
checking for cups-config... /nix/store/ckfkrrhls4rhpyi1026gz30mvr8jzzry-cups-2.4.16-dev/bin/cups-config
checking for CUPS library v2.2 or higher... ./configure: line 3621: --exists: command not found
yes, v2.4.16
checking for CUPS datadir... /nix/store/aixwwqkzsmkfs61nvbmyhjbvsz2jffvf-cups-2.4.16/share/cups
checking for CUPS serverbin... /nix/store/aixwwqkzsmkfs61nvbmyhjbvsz2jffvf-cups-2.4.16/libexec/cups
checking whether compiler supports -Wno-char-subscripts... yes
checking whether compiler supports -Wno-deprecated-declarations... yes
checking whether compiler supports -Wno-format-truncation... yes
checking whether compiler supports -Wno-format-y2k... yes
checking whether compiler supports -Wno-switch... yes
checking whether compiler supports -Wno-unused-result... yes
checking whether compiler supports -fPIE... yes
checking for OS-specific compiler options... -mmacosx-version-min=10.10 -arch x86_64 -arch arm64
configure: creating ./config.status
config.status: creating Makefile
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
build flags: SHELL=/nix/store/3zrx6av2d1141igkcn8477cvbfqpcmcf-bash-5.3p9/bin/bash CUPS_DATADIR=/nix/store/kr21imc5ggxqnl1i7fz333gx3blvkvk6-rollo-printer-1.8.4/share/cups CUPS_SERVERBIN=/nix/store/kr21imc5ggxqnl1i7fz333gx3blvkvk6-rollo-printer-1.8.4/lib/cups
Compiling rastertorollo.c...
Compiling rollo-dither.c...
Linking rastertorollo...
ld: warning: ignoring file /nix/store/vl936sd1vj8s008akm3gibkgyqk30qhz-clang-wrapper-21.1.8/resource-root/lib/darwin/libclang_rt.osx.a, building for macOS-x86_64 but attempting to link with file built for Mac Catalyst-arm64
ld: warning: ignoring file /nix/store/f19dskpf1ah7v5ysmm5y11x1w78yjfjw-cups-2.4.16-lib/lib/libcups.dylib, building for macOS-x86_64 but attempting to link with file built for macOS-arm64
Undefined symbols for architecture x86_64:
  "_cupsFreeOptions", referenced from:
      _main in rastertorollo.o
  "_cupsMarkOptions", referenced from:
      _main in rastertorollo.o
  "_cupsParseOptions", referenced from:
      _main in rastertorollo.o
  "_cupsRasterClose", referenced from:
      _main in rastertorollo.o
  "_cupsRasterOpen", referenced from:
      _main in rastertorollo.o
  "_cupsRasterReadHeader2", referenced from:
      _main in rastertorollo.o
  "_cupsRasterReadPixels", referenced from:
      _main in rastertorollo.o
  "_ppdClose", referenced from:
      _main in rastertorollo.o
  "_ppdErrorString", referenced from:
      _main in rastertorollo.o
  "_ppdFindMarkedChoice", referenced from:
      _start_page in rastertorollo.o
      _end_page in rastertorollo.o
  "_ppdLastError", referenced from:
      _main in rastertorollo.o
  "_ppdMarkDefaults", referenced from:
      _main in rastertorollo.o
  "_ppdOpenFile", referenced from:
      _main in rastertorollo.o
ld: symbol(s) not found for architecture x86_64
clang: [0;1;31merror: [0m[1mlinker command failed with exit code 1 (use -v to see invocation)[0m
make: *** [Makefile:94: rastertorollo] Error 1
```
