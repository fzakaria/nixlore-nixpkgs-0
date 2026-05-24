From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnat16Packages.{gprbuild{,-boot},gnatcoll-core}: fix build
Date: Sun, 24 May 2026 03:58:50 +0000
Message-ID: <523094.c4527330277@nixpkgs.nixlore.dev>
In-Reply-To: <523094@nixpkgs.nixlore.dev>
References: <523094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523094#issuecomment-4527330277
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run locally on my machines. output looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523094`
Commit: `082197615739281c111a4256274e304122f30b27`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gnat16Packages.gpr2

  :white_check_mark: 72 packages built:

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
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.xmlada

---

gnat16Packages.gpr2
<pre>gpr2-build-unit_info-list.ads:92:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-log.ads:137:09: error: completion of nonlimited type cannot be limited
gpr2-log.ads:137:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-log.ads:145:09: error: completion of nonlimited type cannot be limited
gpr2-log.ads:145:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type
gpr2-project-import-set.ads:95:09: error: completion of nonlimited type cannot be limited
gpr2-project-import-set.ads:95:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-project-attribute-set.ads:158:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:158:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-project-attribute-set.ads:167:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:167:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type

   compilation of gpr2-kb-embedded.adb failed
   compilation of gpr2-tree_internal.adb failed
   compilation of gpr2-build-view_tables.adb failed
   compilation of gpr2-project_parser-registry.adb failed
   compilation of gpr2-project_parser.adb failed

gprbuild: *** compilation phase failed
make: *** [Makefile:177: build-lib-static] Error 4</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gnat16Packages.gpr2

  :white_check_mark: 55 packages built:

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
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.xmlada

---

gnat16Packages.gpr2
<pre>gpr2-build-unit_info-list.ads:88:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type
gpr2-build-unit_info-list.ads:92:09: error: completion of nonlimited type cannot be limited
gpr2-build-unit_info-list.ads:92:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-log.ads:137:09: error: completion of nonlimited type cannot be limited
gpr2-log.ads:137:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-log.ads:145:09: error: completion of nonlimited type cannot be limited
gpr2-log.ads:145:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type
gpr2-project-import-set.ads:95:09: error: completion of nonlimited type cannot be limited
gpr2-project-import-set.ads:95:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-project-attribute-set.ads:158:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:158:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-project-attribute-set.ads:167:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:167:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type

   compilation of gpr2-kb-embedded.adb failed
   compilation of gpr2-tree_internal.adb failed
   compilation of gpr2-project_parser-set.ads failed

gprbuild: *** compilation phase failed
make: *** [Makefile:177: build-lib-static] Error 4</pre>
