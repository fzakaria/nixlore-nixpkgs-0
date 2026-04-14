From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cross-compilation support for SuperH (sh4)
Date: Tue, 14 Apr 2026 20:19:02 +0000
Message-ID: <510065.c4246859137@nixpkgs.nixlore.dev>
In-Reply-To: <510065@nixpkgs.nixlore.dev>
References: <510065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510065#issuecomment-4246859137
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510065 --package pkgsCross.sh4.gnused --package pkgsCross.sh4.zlib --package pkgsCross.sh4.coreutils --package pkgsCross.sh4.which --package pkgsCross.sh4.gnutar --package pkgsCross.sh4.screen --package pkgsCross.sh4.binutils --package pkgsCross.sh4.nano --package pkgsCross.sh4.lua --package pkgsCross.sh4.hello --package pkgsCross.sh4.tcl --package pkgsCross.sh4.patch --package pkgsCross.sh4.xz --package pkgsCross.sh4.file --package pkgsCross.sh4.busybox --package pkgsCross.sh4.gnumake --package pkgsCross.sh4.bzip2 --package pkgsCross.sh4.perl --package pkgsCross.sh4.bash --package pkgsCross.sh4.jq --package pkgsCross.sh4.less --package pkgsCross.sh4.sqlite --package pkgsCross.sh4.gawk --package pkgsCross.sh4.diffutils --package pkgsCross.sh4.nasm --package pkgsCross.sh4.gnugrep --package pkgsCross.sh4.findutils`
Commit: `50d007a5b19266a8a7a2ba9dc87151dac9309bd7`

---
### `x86_64-linux`

  :white_check_mark: 82 packages built:

- pkgsCross.sh4.bash
- pkgsCross.sh4.bash.debug (pkgsCross.sh4.bash.debug.debug, pkgsCross.sh4.bash.debug.dev, pkgsCross.sh4.bash.debug.doc, pkgsCross.sh4.bash.debug.info, pkgsCross.sh4.bash.debug.man)
- pkgsCross.sh4.bash.dev (pkgsCross.sh4.bash.dev.debug, pkgsCross.sh4.bash.dev.dev, pkgsCross.sh4.bash.dev.doc, pkgsCross.sh4.bash.dev.info, pkgsCross.sh4.bash.dev.man)
- pkgsCross.sh4.bash.doc (pkgsCross.sh4.bash.doc.debug, pkgsCross.sh4.bash.doc.dev, pkgsCross.sh4.bash.doc.doc, pkgsCross.sh4.bash.doc.info, pkgsCross.sh4.bash.doc.man)
- pkgsCross.sh4.bash.info (pkgsCross.sh4.bash.info.debug, pkgsCross.sh4.bash.info.dev, pkgsCross.sh4.bash.info.doc, pkgsCross.sh4.bash.info.info, pkgsCross.sh4.bash.info.man)
- pkgsCross.sh4.bash.man (pkgsCross.sh4.bash.man.debug, pkgsCross.sh4.bash.man.dev, pkgsCross.sh4.bash.man.doc, pkgsCross.sh4.bash.man.info, pkgsCross.sh4.bash.man.man)
- pkgsCross.sh4.binutils
- pkgsCross.sh4.binutils.info (pkgsCross.sh4.binutils.info.info, pkgsCross.sh4.binutils.info.man)
- pkgsCross.sh4.binutils.man (pkgsCross.sh4.binutils.man.info, pkgsCross.sh4.binutils.man.man)
- pkgsCross.sh4.busybox
- pkgsCross.sh4.busybox.debug (pkgsCross.sh4.busybox.debug.debug)
- pkgsCross.sh4.bzip2
- pkgsCross.sh4.bzip2.bin (pkgsCross.sh4.bzip2.bin.bin, pkgsCross.sh4.bzip2.bin.dev, pkgsCross.sh4.bzip2.bin.man)
- pkgsCross.sh4.bzip2.dev (pkgsCross.sh4.bzip2.dev.bin, pkgsCross.sh4.bzip2.dev.dev, pkgsCross.sh4.bzip2.dev.man)
- pkgsCross.sh4.bzip2.man (pkgsCross.sh4.bzip2.man.bin, pkgsCross.sh4.bzip2.man.dev, pkgsCross.sh4.bzip2.man.man)
- pkgsCross.sh4.coreutils
- pkgsCross.sh4.coreutils.debug (pkgsCross.sh4.coreutils.debug.debug, pkgsCross.sh4.coreutils.debug.info)
- pkgsCross.sh4.coreutils.info (pkgsCross.sh4.coreutils.info.debug, pkgsCross.sh4.coreutils.info.info)
- pkgsCross.sh4.diffutils
- pkgsCross.sh4.diffutils.info (pkgsCross.sh4.diffutils.info.info)
- pkgsCross.sh4.file
- pkgsCross.sh4.file.dev (pkgsCross.sh4.file.dev.dev, pkgsCross.sh4.file.dev.man)
- pkgsCross.sh4.file.man (pkgsCross.sh4.file.man.dev, pkgsCross.sh4.file.man.man)
- pkgsCross.sh4.findutils
- pkgsCross.sh4.findutils.info (pkgsCross.sh4.findutils.info.info, pkgsCross.sh4.findutils.info.locate)
- pkgsCross.sh4.findutils.locate (pkgsCross.sh4.findutils.locate.info, pkgsCross.sh4.findutils.locate.locate)
- pkgsCross.sh4.gawk
- pkgsCross.sh4.gawk.info (pkgsCross.sh4.gawk.info.info, pkgsCross.sh4.gawk.info.man)
- pkgsCross.sh4.gawk.man (pkgsCross.sh4.gawk.man.info, pkgsCross.sh4.gawk.man.man)
- pkgsCross.sh4.gnugrep
- pkgsCross.sh4.gnugrep.info (pkgsCross.sh4.gnugrep.info.info)
- pkgsCross.sh4.gnumake
- pkgsCross.sh4.gnumake.debug (pkgsCross.sh4.gnumake.debug.debug, pkgsCross.sh4.gnumake.debug.doc, pkgsCross.sh4.gnumake.debug.info, pkgsCross.sh4.gnumake.debug.man)
- pkgsCross.sh4.gnumake.doc (pkgsCross.sh4.gnumake.doc.debug, pkgsCross.sh4.gnumake.doc.doc, pkgsCross.sh4.gnumake.doc.info, pkgsCross.sh4.gnumake.doc.man)
- pkgsCross.sh4.gnumake.info (pkgsCross.sh4.gnumake.info.debug, pkgsCross.sh4.gnumake.info.doc, pkgsCross.sh4.gnumake.info.info, pkgsCross.sh4.gnumake.info.man)
- pkgsCross.sh4.gnumake.man (pkgsCross.sh4.gnumake.man.debug, pkgsCross.sh4.gnumake.man.doc, pkgsCross.sh4.gnumake.man.info, pkgsCross.sh4.gnumake.man.man)
- pkgsCross.sh4.gnused
- pkgsCross.sh4.gnused.info (pkgsCross.sh4.gnused.info.info)
- pkgsCross.sh4.gnutar
- pkgsCross.sh4.gnutar.info (pkgsCross.sh4.gnutar.info.info)
- pkgsCross.sh4.hello
- pkgsCross.sh4.jq
- pkgsCross.sh4.jq.bin (pkgsCross.sh4.jq.bin.bin, pkgsCross.sh4.jq.bin.dev, pkgsCross.sh4.jq.bin.doc, pkgsCross.sh4.jq.bin.man)
- pkgsCross.sh4.jq.dev (pkgsCross.sh4.jq.dev.bin, pkgsCross.sh4.jq.dev.dev, pkgsCross.sh4.jq.dev.doc, pkgsCross.sh4.jq.dev.man)
- pkgsCross.sh4.jq.doc (pkgsCross.sh4.jq.doc.bin, pkgsCross.sh4.jq.doc.dev, pkgsCross.sh4.jq.doc.doc, pkgsCross.sh4.jq.doc.man)
- pkgsCross.sh4.jq.man (pkgsCross.sh4.jq.man.bin, pkgsCross.sh4.jq.man.dev, pkgsCross.sh4.jq.man.doc, pkgsCross.sh4.jq.man.man)
- pkgsCross.sh4.less
- pkgsCross.sh4.less.man (pkgsCross.sh4.less.man.man)
- pkgsCross.sh4.lua
- pkgsCross.sh4.lua.doc (pkgsCross.sh4.lua.doc.doc)
- pkgsCross.sh4.nano
- pkgsCross.sh4.nano.doc (pkgsCross.sh4.nano.doc.doc, pkgsCross.sh4.nano.doc.info, pkgsCross.sh4.nano.doc.man)
- pkgsCross.sh4.nano.info (pkgsCross.sh4.nano.info.doc, pkgsCross.sh4.nano.info.info, pkgsCross.sh4.nano.info.man)
- pkgsCross.sh4.nano.man (pkgsCross.sh4.nano.man.doc, pkgsCross.sh4.nano.man.info, pkgsCross.sh4.nano.man.man)
- pkgsCross.sh4.nasm
- pkgsCross.sh4.patch
- pkgsCross.sh4.perl
- pkgsCross.sh4.perl.devdoc (pkgsCross.sh4.perl.devdoc.devdoc, pkgsCross.sh4.perl.devdoc.man, pkgsCross.sh4.perl.devdoc.mini)
- pkgsCross.sh4.perl.man (pkgsCross.sh4.perl.man.devdoc, pkgsCross.sh4.perl.man.man, pkgsCross.sh4.perl.man.mini)
- pkgsCross.sh4.perl.mini (pkgsCross.sh4.perl.mini.devdoc, pkgsCross.sh4.perl.mini.man, pkgsCross.sh4.perl.mini.mini)
- pkgsCross.sh4.screen
- pkgsCross.sh4.screen.info (pkgsCross.sh4.screen.info.info, pkgsCross.sh4.screen.info.man)
- pkgsCross.sh4.screen.man (pkgsCross.sh4.screen.man.info, pkgsCross.sh4.screen.man.man)
- pkgsCross.sh4.sqlite
- pkgsCross.sh4.sqlite.bin (pkgsCross.sh4.sqlite.bin.bin, pkgsCross.sh4.sqlite.bin.debug, pkgsCross.sh4.sqlite.bin.dev, pkgsCross.sh4.sqlite.bin.doc, pkgsCross.sh4.sqlite.bin.man)
- pkgsCross.sh4.sqlite.debug (pkgsCross.sh4.sqlite.debug.bin, pkgsCross.sh4.sqlite.debug.debug, pkgsCross.sh4.sqlite.debug.dev, pkgsCross.sh4.sqlite.debug.doc, pkgsCross.sh4.sqlite.debug.man)
- pkgsCross.sh4.sqlite.dev (pkgsCross.sh4.sqlite.dev.bin, pkgsCross.sh4.sqlite.dev.debug, pkgsCross.sh4.sqlite.dev.dev, pkgsCross.sh4.sqlite.dev.doc, pkgsCross.sh4.sqlite.dev.man)
- pkgsCross.sh4.sqlite.doc (pkgsCross.sh4.sqlite.doc.bin, pkgsCross.sh4.sqlite.doc.debug, pkgsCross.sh4.sqlite.doc.dev, pkgsCross.sh4.sqlite.doc.doc, pkgsCross.sh4.sqlite.doc.man)
- pkgsCross.sh4.sqlite.man (pkgsCross.sh4.sqlite.man.bin, pkgsCross.sh4.sqlite.man.debug, pkgsCross.sh4.sqlite.man.dev, pkgsCross.sh4.sqlite.man.doc, pkgsCross.sh4.sqlite.man.man)
- pkgsCross.sh4.tcl
- pkgsCross.sh4.tcl.man (pkgsCross.sh4.tcl.man.man)
- pkgsCross.sh4.which
- pkgsCross.sh4.which.info (pkgsCross.sh4.which.info.info, pkgsCross.sh4.which.info.man)
- pkgsCross.sh4.which.man (pkgsCross.sh4.which.man.info, pkgsCross.sh4.which.man.man)
- pkgsCross.sh4.xz
- pkgsCross.sh4.xz.bin (pkgsCross.sh4.xz.bin.bin, pkgsCross.sh4.xz.bin.dev, pkgsCross.sh4.xz.bin.doc, pkgsCross.sh4.xz.bin.man)
- pkgsCross.sh4.xz.dev (pkgsCross.sh4.xz.dev.bin, pkgsCross.sh4.xz.dev.dev, pkgsCross.sh4.xz.dev.doc, pkgsCross.sh4.xz.dev.man)
- pkgsCross.sh4.xz.doc (pkgsCross.sh4.xz.doc.bin, pkgsCross.sh4.xz.doc.dev, pkgsCross.sh4.xz.doc.doc, pkgsCross.sh4.xz.doc.man)
- pkgsCross.sh4.xz.man (pkgsCross.sh4.xz.man.bin, pkgsCross.sh4.xz.man.dev, pkgsCross.sh4.xz.man.doc, pkgsCross.sh4.xz.man.man)
- pkgsCross.sh4.zlib
- pkgsCross.sh4.zlib.dev (pkgsCross.sh4.zlib.dev.dev, pkgsCross.sh4.zlib.dev.static)
- pkgsCross.sh4.zlib.static (pkgsCross.sh4.zlib.static.dev, pkgsCross.sh4.zlib.static.static)
