From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yajl: add bin & dev outputs
Date: Mon, 26 Jan 2026 13:22:34 +0000
Message-ID: <482332.c3799584596@nixpkgs.nixlore.dev>
In-Reply-To: <482332@nixpkgs.nixlore.dev>
References: <482332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482332#issuecomment-3799584596
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482332 --package luastatus --package libmodsecurity --package mudlet --package python3.pkgs.jsonslicer --package crun --package kodi --package kore --package libguestfs --package python3.pkgs.ijson --package i3 --package jftui --package kraft --package io --package gnome-boxes --package kcat --package collectd --package xen --package grive2 --package nginxModules.modsecurity`
Commit: `7b52bf471af735f0967d933c675f7fd11964953b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mudlet

  :white_check_mark: 27 packages built:

- collectd
- crun
- gnome-boxes
- grive2
- i3
- i3.debug (i3.debug.debug)
- io
- jftui
- kcat
- kodi
- kore
- kraft
- libguestfs
- libguestfs.guestfsd (libguestfs.guestfsd.guestfsd)
- libmodsecurity
- libmodsecurity.dev (libmodsecurity.dev.dev)
- luastatus
- nginxModules.modsecurity.src
- python3.pkgs.ijson
- python3.pkgs.ijson.dist (python3.pkgs.ijson.dist.dist)
- python3.pkgs.jsonslicer
- python3.pkgs.jsonslicer.dist (python3.pkgs.jsonslicer.dist.dist)
- xen
- xen.boot (xen.boot.boot, xen.boot.dev, xen.boot.doc, xen.boot.man)
- xen.dev (xen.dev.boot, xen.dev.dev, xen.dev.doc, xen.dev.man)
- xen.doc (xen.doc.boot, xen.doc.dev, xen.doc.doc, xen.doc.man)
- xen.man (xen.man.boot, xen.man.dev, xen.man.doc, xen.man.man)

---

Error logs: `x86_64-linux`

mudlet
<pre>/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:561:1: note: &#x27;i_names&#x27; declared here
  561 | i_names(UChar* key ARG_UNUSED, NameEntry* e, INamesArg* arg)
      | ^~~~~~~
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c: In function &#x27;onig_renumber_name_table&#x27;:
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:616:24: error: passing argument 2 of &#x27;onig_st_foreach&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  616 |     onig_st_foreach(t, i_renumber_name, (HashDataType )map);
      |                        ^~~~~~~~~~~~~~~
      |                        |
      |                        int (*)(OnigUChar *, NameEntry *, GroupNumRemap *) {aka int (*)(unsigned char *, NameEntry *, GroupNumRemap *)}
/build/source/3rdparty/edbee-lib/vendor/onig/st.h:128:28: note: expected &#x27;int (*)(void)&#x27; but argument is of type &#x27;int (*)(OnigUChar *, NameEntry *, GroupNumRemap *)&#x27; {aka &#x27;int (*)(unsigned char *, NameEntry *, GroupNumRemap *)&#x27;}
  128 | int st_foreach(st_table *, int (*)(ANYARGS), st_data_t);
      |                            ^~~~~~~~~~~~~~~~
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:594:1: note: &#x27;i_renumber_name&#x27; declared here
  594 | i_renumber_name(UChar* key ARG_UNUSED, NameEntry* e, GroupNumRemap* map)
      | ^~~~~~~~~~~~~~~
[ 64%] Building C object 3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/__/vendor/onig/regposerr.c.o
make[2]: *** [3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/build.make:1269: 3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/__/vendor/onig/regparse.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:452: 3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
