From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inih: add dev output
Date: Mon, 26 Jan 2026 20:18:52 +0000
Message-ID: <482249.c3801575492@nixpkgs.nixlore.dev>
In-Reply-To: <482249@nixpkgs.nixlore.dev>
References: <482249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482249#issuecomment-3801575492
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482249 --package tio --package gamemode --package flex-launcher --package liblcf --package xdg-desktop-portal-termfilechooser --package imv --package xfsprogs --package buffybox --package exiv2 --package azahar --package inih --package qzdl --package rsgain --package iptsd --package xdg-desktop-portal-wlr --package vgmplay-libvgm --package wob`
Commit: `ac24eba7a487ddcb09e7ac233136ea117693dd46`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- azahar
- flex-launcher

  :white_check_mark: 12 packages built:

- exiv2
- exiv2.dev (exiv2.dev.dev, exiv2.dev.doc, exiv2.dev.lib, exiv2.dev.man)
- exiv2.doc (exiv2.doc.dev, exiv2.doc.doc, exiv2.doc.lib, exiv2.doc.man)
- exiv2.lib (exiv2.lib.dev, exiv2.lib.doc, exiv2.lib.lib, exiv2.lib.man)
- exiv2.man (exiv2.man.dev, exiv2.man.doc, exiv2.man.lib, exiv2.man.man)
- inih
- inih.dev (inih.dev.dev)
- liblcf
- qzdl
- rsgain
- tio
- vgmplay-libvgm

---

Error logs: `x86_64-darwin`

azahar
<pre>
    Qt6::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (1.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    QT_OPTIONAL_TOOLS_PATH

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

flex-launcher
<pre>
/nix/var/nix/builds/nix-90306-2167603062/source/src/util.c:105:67: warning: passing &#x27;char *[2]&#x27; to parameter of type &#x27;const char **&#x27; discards qualifiers in nested pointer types [-Wincompatible-pointer-types-discards-qualifiers]
  105 |         *config_file_path = find_file(FILENAME_DEFAULT_CONFIG, 2, prefixes);
      |                                                                   ^~~~~~~~
/nix/var/nix/builds/nix-90306-2167603062/source/src/util.h:35:66: note: passing argument to parameter &#x27;prefixes&#x27; here
   35 | char *find_file(const char *file, int num_prefixes, const char **prefixes);
      |                                                                  ^
1 warning generated.
[ 75%] Building C object src/CMakeFiles/flex-launcher.dir/debug.c.o
[ 75%] Building C object src/CMakeFiles/flex-launcher.dir/image.c.o
clangclang: : warning: warning: argument unused during compilation: &#x27;-s&#x27; [-Wunused-command-line-argument]argument unused during compilation: &#x27;-s&#x27; [-Wunused-command-line-argument]

/nix/var/nix/builds/nix-90306-2167603062/source/src/image.c:402:23: error: use of undeclared identifier &#x27;PATH_FONTS_RELATIVE&#x27;
  402 |         prefixes[1] = PATH_FONTS_RELATIVE;
      |                       ^~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [src/CMakeFiles/flex-launcher.dir/build.make:107: src/CMakeFiles/flex-launcher.dir/image.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:128: src/CMakeFiles/flex-launcher.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
