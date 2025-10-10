From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove usages of obsolete pie hardening flag
Date: Fri, 10 Oct 2025 17:38:02 +0000
Message-ID: <449771.c3391451274@nixpkgs.nixlore.dev>
In-Reply-To: <449771@nixpkgs.nixlore.dev>
References: <449771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449771#issuecomment-3391451274
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4 failures, already broken on parent commit.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449771 --checkout commit --package pkgsMusl.syncthing --package gawk --package faustPhysicalModeling --package memcached --package sdcc --package lix --package netclient --package pkgsStatic.go --package pkgsMusl.clickhouse-backup --package pkgsCross.aarch64-multiplatform.syncthing --package pkgsCross.aarch64-multiplatform.go --package nixosTests.traefik --package gcc --package lwan --package seabios --package python3 --package solo5 --package socat --package isc-cron --package _2ship2harkinian --package rspamd --package privoxy --package tailscale --package icecast --package postgresql --package weechat --package chrony --package sshesame --package clickhouse-backup --package ocaml --package binutils --package prismlauncher --package pkgsMusl.go --package keydb --package syslinux --package fpc --package pkgsStatic.syncthing --package busybox --package ntp --package clisp --package dnsmasq --package yosys --package libpq --package openssh --package lynx --package bakelite --package nginx --package nixosTests.boot.biosCdrom --package postfix --package redict --package go --package pkgsCross.aarch64-multiplatform.clickhouse-backup --package kexec-tools --package go.passthru.tests.clickhouse-backup-is-pie --package mongodb --package pkgsCross.ppc64-elfv1.buildPackages.go --package wasm --package syncthing --package pkgsStatic.clickhouse-backup --package valgrind --package ghc --package buildah --package tengine --package pkgsCross.ppc64-elfv1.clickhouse-backup`
Commit: `dfd83c47682977cb85eee0374dd64fe3e6ec1280`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- keydb
- lwan
- mongodb
- redict

  :white_check_mark: 2 tests built:

- nixosTests.boot.biosCdrom
- nixosTests.traefik

  :white_check_mark: 95 packages built:

- _2ship2harkinian
- bakelite
- binutils
- binutils.info (binutils.info.info, binutils.info.man)
- binutils.man (binutils.man.info, binutils.man.man)
- buildah
- buildah.man (buildah.man.man)
- busybox
- busybox.debug (busybox.debug.debug)
- chrony
- chrony.man (chrony.man.man)
- clickhouse-backup
- clisp
- dnsmasq
- faustPhysicalModeling
- fpc
- gawk
- gawk.info (gawk.info.info, gawk.info.man)
- gawk.man (gawk.man.info, gawk.man.man)
- gcc
- gcc.info (gcc.info.info, gcc.info.man)
- gcc.man (gcc.man.info, gcc.man.man)
- ghc
- ghc.doc (ghc.doc.doc)
- go
- go.passthru.tests.clickhouse-backup-is-pie
- icecast
- isc-cron
- kexec-tools
- libpq
- libpq.debug (libpq.debug.debug, libpq.debug.dev)
- libpq.dev (libpq.dev.debug, libpq.dev.dev)
- lix
- lix.debug (lix.debug.debug, lix.debug.dev, lix.debug.devdoc, lix.debug.doc, lix.debug.man)
- lix.dev (lix.dev.debug, lix.dev.dev, lix.dev.devdoc, lix.dev.doc, lix.dev.man)
- lix.devdoc (lix.devdoc.debug, lix.devdoc.dev, lix.devdoc.devdoc, lix.devdoc.doc, lix.devdoc.man)
- lix.doc (lix.doc.debug, lix.doc.dev, lix.doc.devdoc, lix.doc.doc, lix.doc.man)
- lix.man (lix.man.debug, lix.man.dev, lix.man.devdoc, lix.man.doc, lix.man.man)
- lynx
- memcached
- netclient
- nginx
- nginx.doc (nginx.doc.doc)
- ntp
- ocaml
- openssh
- pkgsCross.aarch64-multiplatform.clickhouse-backup
- pkgsCross.aarch64-multiplatform.go
- pkgsCross.aarch64-multiplatform.syncthing
- pkgsCross.ppc64-elfv1.buildPackages.go
- pkgsCross.ppc64-elfv1.clickhouse-backup
- pkgsMusl.clickhouse-backup
- pkgsMusl.go
- pkgsMusl.syncthing
- pkgsStatic.clickhouse-backup
- pkgsStatic.go
- pkgsStatic.syncthing
- postfix
- postgresql
- postgresql.debug (postgresql.debug.debug, postgresql.debug.dev, postgresql.debug.doc, postgresql.debug.jit, postgresql.debug.lib, postgresql.debug.man, postgresql.debug.plperl, postgresql.debug.plpython3, postgresql.debug.pltcl)
- postgresql.dev (postgresql.dev.debug, postgresql.dev.dev, postgresql.dev.doc, postgresql.dev.jit, postgresql.dev.lib, postgresql.dev.man, postgresql.dev.plperl, postgresql.dev.plpython3, postgresql.dev.pltcl)
- postgresql.doc (postgresql.doc.debug, postgresql.doc.dev, postgresql.doc.doc, postgresql.doc.jit, postgresql.doc.lib, postgresql.doc.man, postgresql.doc.plperl, postgresql.doc.plpython3, postgresql.doc.pltcl)
- postgresql.jit (postgresql.jit.debug, postgresql.jit.dev, postgresql.jit.doc, postgresql.jit.jit, postgresql.jit.lib, postgresql.jit.man, postgresql.jit.plperl, postgresql.jit.plpython3, postgresql.jit.pltcl)
- postgresql.lib (postgresql.lib.debug, postgresql.lib.dev, postgresql.lib.doc, postgresql.lib.jit, postgresql.lib.lib, postgresql.lib.man, postgresql.lib.plperl, postgresql.lib.plpython3, postgresql.lib.pltcl)
- postgresql.man (postgresql.man.debug, postgresql.man.dev, postgresql.man.doc, postgresql.man.jit, postgresql.man.lib, postgresql.man.man, postgresql.man.plperl, postgresql.man.plpython3, postgresql.man.pltcl)
- postgresql.plperl (postgresql.plperl.debug, postgresql.plperl.dev, postgresql.plperl.doc, postgresql.plperl.jit, postgresql.plperl.lib, postgresql.plperl.man, postgresql.plperl.plperl, postgresql.plperl.plpython3, postgresql.plperl.pltcl)
- postgresql.plpython3 (postgresql.plpython3.debug, postgresql.plpython3.dev, postgresql.plpython3.doc, postgresql.plpython3.jit, postgresql.plpython3.lib, postgresql.plpython3.man, postgresql.plpython3.plperl, postgresql.plpython3.plpython3, postgresql.plpython3.pltcl)
- postgresql.pltcl (postgresql.pltcl.debug, postgresql.pltcl.dev, postgresql.pltcl.doc, postgresql.pltcl.jit, postgresql.pltcl.lib, postgresql.pltcl.man, postgresql.pltcl.plperl, postgresql.pltcl.plpython3, postgresql.pltcl.pltcl)
- prismlauncher
- privoxy
- python3
- python3.debug (python3.debug.debug)
- rspamd
- sdcc
- sdcc.doc (sdcc.doc.doc, sdcc.doc.man)
- sdcc.man (sdcc.man.doc, sdcc.man.man)
- seabios
- seabios.doc (seabios.doc.doc)
- socat
- solo5
- solo5.debug (solo5.debug.debug)
- sshesame
- syncthing
- syslinux
- tailscale
- tailscale.derper (tailscale.derper.derper)
- tengine
- valgrind
- valgrind.debug (valgrind.debug.debug, valgrind.debug.dev, valgrind.debug.doc, valgrind.debug.man)
- valgrind.dev (valgrind.dev.debug, valgrind.dev.dev, valgrind.dev.doc, valgrind.dev.man)
- valgrind.doc (valgrind.doc.debug, valgrind.doc.dev, valgrind.doc.doc, valgrind.doc.man)
- valgrind.man (valgrind.man.debug, valgrind.man.dev, valgrind.man.doc, valgrind.man.man)
- wasm
- weechat
- yosys

---

Error logs: `x86_64-linux`

keydb
<pre>*** Preparing to test memory region 7ffff5580000 (8388608 bytes)
*** Preparing to test memory region 7ffff5d80000 (11010048 bytes)
*** Preparing to test memory region 7ffff6965000 (24576 bytes)
*** Preparing to test memory region 7ffff697c000 (8192 bytes)
*** Preparing to test memory region 7ffff6ffc000 (53248 bytes)
*** Preparing to test memory region 7ffff700a000 (24576 bytes)
*** Preparing to test memory region 7ffff746e000 (16384 bytes)
*** Preparing to test memory region 7ffff77f6000 (4096 bytes)
*** Preparing to test memory region 7ffff7e7a000 (45056 bytes)
*** Preparing to test memory region 7ffff7e8a000 (8192 bytes)
*** Preparing to test memory region 7ffff7f7d000 (4096 bytes)
*** Preparing to test memory region 7ffff7f8d000 (8192 bytes)
*** Preparing to test memory region 7ffff7f9f000 (4096 bytes)
*** Preparing to test memory region 7ffff7fbe000 (8192 bytes)
.O.] (context: type eval line 6 cmd {assert {[string match $pattern $result]}} proc ::test)
*** [err]: Stress subkey expires in tests/unit/expire.tcl
Expected &#x27;990&#x27; to be equal to &#x27;0&#x27; (context: type eval line 20 cmd {assert_equal [r dbsize] 0} proc ::test)
*** [err]: GETEX propagate as to replica as PERSIST, DEL, or nothing in tests/unit/expire.tcl
Expected &#x27;expiremember hash_635 field_709 938 ms&#x27; to match &#x27;set foo bar PX 100000&#x27; (context: type source line 850 file /build/source/tests/test_helper.tcl cmd {assert_match [lindex $patterns $j] [read_from_replication_stream $s]} proc ::assert_replication_stream level 1)
Cleanup: may take some time... OK</pre>

lwan
<pre>  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The C compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/p4jmprzahjsrg1iv0sizid21ggbgf19f-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
CMake Error at CMakeLists.txt:2 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

mongodb
<pre>                 from src/mongo/db/pipeline/document_source.h:55,
                 from src/mongo/db/pipeline/window_function/window_function.h:32,
                 from src/mongo/db/pipeline/window_function/window_function_integral.h:32,
                 from src/mongo/db/pipeline/window_function/window_function_integral.cpp:30:
src/mongo/util/aligned.h:170:88: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  170 |             aligned_detail::roundUpByStep&lt;stdx::hardware_destructive_interference_size&gt;(sizeof(T))&gt;;
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
src/mongo/util/aligned.h:170:88: note: its value can vary between compiler versions or with different ‘-mtune’ or ‘-mcpu’ flags
src/mongo/util/aligned.h:170:88: note: if this use is part of a public ABI, change it to instead use a constant variable you define
src/mongo/util/aligned.h:170:88: note: the default value for the current CPU tuning is 64 bytes
src/mongo/util/aligned.h:170:88: note: you can stabilize this value with ‘--param hardware_destructive_interference_size=64’, or disable this warning with ‘8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Winterference-size-Wno-interference-size8;;’
src/mongo/util/aligned.h:170:99: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  170 |             aligned_detail::roundUpByStep&lt;stdx::hardware_destructive_interference_size&gt;(sizeof(T))&gt;;
      |                                                                                                   ^
src/mongo/util/aligned.h:205:85: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  205 |                                        stdx::hardware_constructive_interference_size&gt;;
      |                                                                                     ^
src/mongo/util/aligned.h:205:85: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
scons: building terminated because of errors.
build/nixos/mongo/util/pcre.o failed: Error 1</pre>

redict
<pre>  19 seconds - unit/cluster/links
  28 seconds - unit/wait
  47 seconds - integration/psync2
  42 seconds - unit/hyperloglog
  82 seconds - integration/replication
  87 seconds - integration/aof-multi-part
  105 seconds - unit/aofrw
  156 seconds - integration/replication-psync
  213 seconds - unit/obuf-limits
  0 seconds - list-large-memory
  0 seconds - set-large-memory
  0 seconds - bitops-large-memory
  122 seconds - defrag
  1 seconds - violations

!!! WARNING The following tests failed:

*** [err]: AOF will open a temporary INCR AOF to accumulate data until the first AOFRW success when AOF is dynamically enabled in tests/integration/aof-multi-part.tcl
Expected &#x27;file appendonly.aof.2.base.rdb seq 2 type b&#x27; to be equal to &#x27;file appendonly.aof.1.base.rdb seq 1 type b&#x27; (context: type source line 131 file /build/source/tests/support/aofmanifest.tcl cmd {assert_equal [lindex $lines $i] [lindex $content $i]} proc ::assert_aof_manifest_content level 2)
Cleanup: may take some time... OK</pre>
