From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gnat-bootstrap14: fix gnat14 build on aarch64-linux
Date: Sun, 22 Feb 2026 20:50:41 +0000
Message-ID: <493093.c3941684810@nixpkgs.nixlore.dev>
In-Reply-To: <493093@nixpkgs.nixlore.dev>
References: <493093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493093#issuecomment-3941684810
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493093`
Commit: `b871a3e45bb7fcbb08464729a4b8d52fbd1e9c33`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gnat15Packages.gnatprove

  :white_check_mark: 54 packages built:

- coreboot-toolchain.aarch64
- coreboot-toolchain.arm
- coreboot-toolchain.i386
- coreboot-toolchain.ppc64
- coreboot-toolchain.riscv
- coreboot-toolchain.x64
- gnat-bootstrap14
- gnat14 (gnat14Packages.gnat)
- gnat14.info (gnat14Packages.gnat.info)
- gnat14.man (gnat14Packages.gnat.man)
- gnat14Packages.gnatcoll-core
- gnat14Packages.gnatcoll-cpp
- gnat14Packages.gnatcoll-db2ada
- gnat14Packages.gnatcoll-gmp
- gnat14Packages.gnatcoll-iconv
- gnat14Packages.gnatcoll-lzma
- gnat14Packages.gnatcoll-omp
- gnat14Packages.gnatcoll-postgres
- gnat14Packages.gnatcoll-python3
- gnat14Packages.gnatcoll-readline
- gnat14Packages.gnatcoll-sql
- gnat14Packages.gnatcoll-sqlite
- gnat14Packages.gnatcoll-syslog
- gnat14Packages.gnatcoll-xref
- gnat14Packages.gnatcoll-zlib
- gnat14Packages.gnatinspect
- gnat14Packages.gnatprove
- gnat14Packages.gpr2
- gnat14Packages.gprbuild
- gnat14Packages.gprbuild-boot
- gnat14Packages.xmlada
- gnat15 (gnat15Packages.gnat)
- gnat15.info (gnat15Packages.gnat.info)
- gnat15.man (gnat15Packages.gnat.man)
- gnat15Packages.gnatcoll-core
- gnat15Packages.gnatcoll-cpp
- gnat15Packages.gnatcoll-db2ada
- gnat15Packages.gnatcoll-gmp
- gnat15Packages.gnatcoll-iconv
- gnat15Packages.gnatcoll-lzma
- gnat15Packages.gnatcoll-omp
- gnat15Packages.gnatcoll-postgres
- gnat15Packages.gnatcoll-python3
- gnat15Packages.gnatcoll-readline
- gnat15Packages.gnatcoll-sql
- gnat15Packages.gnatcoll-sqlite
- gnat15Packages.gnatcoll-syslog
- gnat15Packages.gnatcoll-xref
- gnat15Packages.gnatcoll-zlib
- gnat15Packages.gnatinspect
- gnat15Packages.gpr2
- gnat15Packages.gprbuild
- gnat15Packages.gprbuild-boot
- gnat15Packages.xmlada

---

Error logs: `aarch64-linux`

gnat15Packages.gnatprove
<pre>   [Ada]          why-keywords.adb
   [Ada]          pprint.adb
   [Ada]          flow_utility-proof_dependencies.adb
   [Ada]          ce_fuzzer.adb
   [Ada]          ce_parsing.adb
   [Ada]          ce_utils.adb
   [Ada]          ce_values.adb
   [Ada]          flow-control_flow_graph-utility.adb
   [Ada]          ce_interval_sets.adb
   [Ada]          ce_pretty_printing.adb
   [Ada]          gnat2why-expr-loops-inv.adb
ce_parsing.adb:1076:22: warning: in instantiation at line 544 [-gnatw.a]
ce_parsing.adb:1076:22: warning: assertion will fail at run time [-gnatw.a]

   compilation of ce_parsing.adb failed

gprbuild: *** compilation phase failed
make[1]: *** [Makefile:75: build] Error 4
make[1]: Leaving directory &#x27;/build/source/gnat2why&#x27;
make: *** [Makefile:139: gnat2why] Error 2</pre>
