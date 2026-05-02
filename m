From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc16, gccgo16, gfortran16, gnat16: init at 16.1.0
Date: Sat, 02 May 2026 07:13:26 +0000
Message-ID: <515185.c4363265498@nixpkgs.nixlore.dev>
In-Reply-To: <515185@nixpkgs.nixlore.dev>
References: <515185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515185#issuecomment-4363265498
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515185`
Commit: `737cfadf0b6007232b0ea3f69f69d4593d8d8e17`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- gnat16Packages.gnatprove
- tests.cc-wrapper.supported

  :white_check_mark: 34 packages built:

- fastStdenv (gcc16Stdenv)
- gcc16
- gcc16.info
- gcc16.man
- gccgo16
- gccgo16.info
- gccgo16.man
- gfortran16
- gfortran16.info
- gfortran16.man
- gnat16
- gnat16.info
- gnat16.man
- gnat16Packages.gnatcoll-core
- gnat16Packages.gnatcoll-cpp
- gnat16Packages.gnatcoll-db2ada
- gnat16Packages.gnatcoll-gmp
- gnat16Packages.gnatcoll-iconv
- gnat16Packages.gnatcoll-lzma
- gnat16Packages.gnatcoll-omp
- gnat16Packages.gnatcoll-postgres
- gnat16Packages.gnatcoll-python3
- gnat16Packages.gnatcoll-readline
- gnat16Packages.gnatcoll-sql
- gnat16Packages.gnatcoll-sqlite
- gnat16Packages.gnatcoll-syslog
- gnat16Packages.gnatcoll-xref
- gnat16Packages.gnatcoll-zlib
- gnat16Packages.gnatinspect
- gnat16Packages.gpr2
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.xmlada
- tests.cc-wrapper.gccTests.gcc16Stdenv

---

Error logs: `aarch64-linux`

gnat16Packages.gnatprove
<pre>   [Ada]          ce_display.adb
   [Ada]          gnat2why-expr.adb
   [Ada]          gnat2why-expr-loops.adb
   [Ada]          ce_fuzzer.adb
   [Ada]          ce_parsing.adb
   [Ada]          ce_utils.adb
   [Ada]          ce_values.adb
   [Ada]          graphs.adb
   [Ada]          flow_utility-proof_dependencies.adb
   [Ada]          why-atree-accessors.ads
   [Ada]          why-atree-builders.adb
ce_parsing.adb:1076:22: warning: in instantiation at line 544 [-gnatw.a]
ce_parsing.adb:1076:22: warning: assertion will fail at run time [-gnatw.a]

   compilation of ce_parsing.adb failed

gprbuild: *** compilation phase failed
make[1]: *** [Makefile:75: build] Error 4
make[1]: Leaving directory &#x27;/build/source/gnat2why&#x27;
make: *** [Makefile:139: gnat2why] Error 2</pre>
