From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat{,13,14,15,16}Packages: 25.0.0 -> 26.0.0, fix build
Date: Wed, 03 Jun 2026 04:22:38 +0000
Message-ID: <521558.c4609042475@nixpkgs.nixlore.dev>
In-Reply-To: <521558@nixpkgs.nixlore.dev>
References: <521558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521558#issuecomment-4609042475
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current state of this PR

## `nixpkgs-review` result for [#521558](https://github.com/NixOS/nixpkgs/pull/521558)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521558`
Commit: [`b19ab4d54aaf43b94a07db07bf12353e8f242619`](https://github.com/NixOS/nixpkgs/commit/b19ab4d54aaf43b94a07db07bf12353e8f242619) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b19ab4d54aaf43b94a07db07bf12353e8f242619..pull/521558/head))
Merge: [`5ab2e392f2e64fedffcd8d120306db6fd013345e`](https://github.com/NixOS/nixpkgs/commit/5ab2e392f2e64fedffcd8d120306db6fd013345e)

Logs: https://github.com/sempiternal-aurora/nixpkgs-review-gha/actions/runs/26808384520

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gnat15Packages.gnatprove

  :white_check_mark: 98 packages built:

- alire
- florist
- gnatPackages.gnatcoll-core (gnat13Packages.gnatcoll-core)
- gnatPackages.gnatcoll-cpp (gnat13Packages.gnatcoll-cpp)
- gnatPackages.gnatcoll-db2ada (gnat13Packages.gnatcoll-db2ada)
- gnatPackages.gnatcoll-gmp (gnat13Packages.gnatcoll-gmp)
- gnatPackages.gnatcoll-iconv (gnat13Packages.gnatcoll-iconv)
- gnatPackages.gnatcoll-lzma (gnat13Packages.gnatcoll-lzma)
- gnatPackages.gnatcoll-omp (gnat13Packages.gnatcoll-omp)
- gnatPackages.gnatcoll-postgres (gnat13Packages.gnatcoll-postgres)
- gnatPackages.gnatcoll-python3 (gnat13Packages.gnatcoll-python3)
- gnatPackages.gnatcoll-readline (gnat13Packages.gnatcoll-readline)
- gnatPackages.gnatcoll-sql (gnat13Packages.gnatcoll-sql)
- gnatPackages.gnatcoll-sqlite (gnat13Packages.gnatcoll-sqlite)
- gnatPackages.gnatcoll-syslog (gnat13Packages.gnatcoll-syslog)
- gnatPackages.gnatcoll-xref (gnat13Packages.gnatcoll-xref)
- gnatPackages.gnatcoll-zlib (gnat13Packages.gnatcoll-zlib)
- gnatPackages.gnatinspect (gnat13Packages.gnatinspect)
- gnatprove (gnatPackages.gnatprove)
- gnatPackages.gpr2 (gnat13Packages.gpr2)
- gprbuild (gnatPackages.gprbuild)
- gnatPackages.gprbuild-boot (gnat13Packages.gprbuild-boot)
- gnatPackages.sarif-ada (gnat13Packages.sarif-ada)
- gnatPackages.vss-extra (gnat13Packages.vss-extra)
- gnatPackages.vss-text (gnat13Packages.vss-text)
- gnatPackages.xmlada (gnat13Packages.xmlada)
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
- gnat14Packages.sarif-ada
- gnat14Packages.vss-extra
- gnat14Packages.vss-text
- gnat14Packages.xmlada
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
- gnat15Packages.sarif-ada
- gnat15Packages.vss-extra
- gnat15Packages.vss-text
- gnat15Packages.xmlada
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
- gnat16Packages.gnatprove
- gnat16Packages.gpr2
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.sarif-ada
- gnat16Packages.vss-extra
- gnat16Packages.vss-text
- gnat16Packages.xmlada
- powerjoular

---

gnat15Packages.gnatprove
<pre>   [Ada]          string_utils.adb
   [Ada]          assumption_types.adb
   [Ada]          assumptions.adb
   [Ada]          assumptions-search.adb
   [Ada]          platform.adb
   [Ada]          print_table.adb
   [Ada]          report_database.adb
   [Ada]          spark2014vsn.adb
   [Ada]          vc_kinds.adb
   [Ada]          hash_cons.adb
gpr2-utils-hash.ads:31:41: warning: too many elements for type &quot;Hash_Digest&quot; defined at line 19 [enabled by default]
gpr2-utils-hash.ads:31:41: warning: expected 40 elements; found 64 elements [enabled by default]
gpr2-utils-hash.ads:31:41: warning: Constraint_Error will be raised at run time [enabled by default]

   compilation of gnatprove.adb failed

gprbuild: *** compilation phase failed
make[1]: *** [Makefile.gnatprove:8: build] Error 4
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:194: gnatprove] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gnat15Packages.gnatprove

  :white_check_mark: 71 packages built:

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
- gnat14Packages.sarif-ada
- gnat14Packages.vss-extra
- gnat14Packages.vss-text
- gnat14Packages.xmlada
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
- gnat15Packages.sarif-ada
- gnat15Packages.vss-extra
- gnat15Packages.vss-text
- gnat15Packages.xmlada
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
- gnat16Packages.gnatprove
- gnat16Packages.gpr2
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.sarif-ada
- gnat16Packages.vss-extra
- gnat16Packages.vss-text
- gnat16Packages.xmlada

---

gnat15Packages.gnatprove
<pre>   [Ada]          string_utils.adb
   [Ada]          assumption_types.adb
   [Ada]          assumptions.adb
   [Ada]          assumptions-search.adb
   [Ada]          platform.adb
   [Ada]          print_table.adb
   [Ada]          report_database.adb
   [Ada]          spark2014vsn.adb
   [Ada]          vc_kinds.adb
   [Ada]          hash_cons.adb
gpr2-utils-hash.ads:31:41: warning: too many elements for type &quot;Hash_Digest&quot; defined at line 19 [enabled by default]
gpr2-utils-hash.ads:31:41: warning: expected 40 elements; found 64 elements [enabled by default]
gpr2-utils-hash.ads:31:41: warning: Constraint_Error will be raised at run time [enabled by default]

   compilation of gnatprove.adb failed

gprbuild: *** compilation phase failed
make[1]: *** [Makefile.gnatprove:8: build] Error 4
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:194: gnatprove] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 97 packages failed to build:

- alire
- gnatPackages.gnatcoll-core (gnat13Packages.gnatcoll-core)
- gnatPackages.gnatcoll-cpp (gnat13Packages.gnatcoll-cpp)
- gnatPackages.gnatcoll-db2ada (gnat13Packages.gnatcoll-db2ada)
- gnatPackages.gnatcoll-gmp (gnat13Packages.gnatcoll-gmp)
- gnatPackages.gnatcoll-iconv (gnat13Packages.gnatcoll-iconv)
- gnatPackages.gnatcoll-lzma (gnat13Packages.gnatcoll-lzma)
- gnatPackages.gnatcoll-omp (gnat13Packages.gnatcoll-omp)
- gnatPackages.gnatcoll-postgres (gnat13Packages.gnatcoll-postgres)
- gnatPackages.gnatcoll-python3 (gnat13Packages.gnatcoll-python3)
- gnatPackages.gnatcoll-readline (gnat13Packages.gnatcoll-readline)
- gnatPackages.gnatcoll-sql (gnat13Packages.gnatcoll-sql)
- gnatPackages.gnatcoll-sqlite (gnat13Packages.gnatcoll-sqlite)
- gnatPackages.gnatcoll-syslog (gnat13Packages.gnatcoll-syslog)
- gnatPackages.gnatcoll-xref (gnat13Packages.gnatcoll-xref)
- gnatPackages.gnatcoll-zlib (gnat13Packages.gnatcoll-zlib)
- gnatPackages.gnatinspect (gnat13Packages.gnatinspect)
- gnatprove (gnatPackages.gnatprove)
- gnatPackages.gpr2 (gnat13Packages.gpr2)
- gprbuild (gnatPackages.gprbuild)
- gnatPackages.gprbuild-boot (gnat13Packages.gprbuild-boot)
- gnatPackages.sarif-ada (gnat13Packages.sarif-ada)
- gnatPackages.vss-extra (gnat13Packages.vss-extra)
- gnatPackages.vss-text (gnat13Packages.vss-text)
- gnatPackages.xmlada (gnat13Packages.xmlada)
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
- gnat14Packages.sarif-ada
- gnat14Packages.vss-extra
- gnat14Packages.vss-text
- gnat14Packages.xmlada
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
- gnat15Packages.gnatprove
- gnat15Packages.gpr2
- gnat15Packages.gprbuild
- gnat15Packages.gprbuild-boot
- gnat15Packages.sarif-ada
- gnat15Packages.vss-extra
- gnat15Packages.vss-text
- gnat15Packages.xmlada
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
- gnat16Packages.gnatprove
- gnat16Packages.gpr2
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.sarif-ada
- gnat16Packages.vss-extra
- gnat16Packages.vss-text
- gnat16Packages.xmlada

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
