From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 21 Aug 2026 16:18:01 +0000
Message-ID: <539937.c5372419724@nixpkgs.nixlore.dev>
In-Reply-To: <539937@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#issuecomment-5372419724
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539937`
Commit: `7e0314e1abd6ebdf3b3e9c3faec0d1f11bc25acf`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gnat16Packages.gpr2

  :white_check_mark: 64 packages built:

- alire
- florist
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
- gnatPackages.gnatcoll-core (gnat15Packages.gnatcoll-core)
- gnatPackages.gnatcoll-cpp (gnat15Packages.gnatcoll-cpp)
- gnatPackages.gnatcoll-db2ada (gnat15Packages.gnatcoll-db2ada)
- gnatPackages.gnatcoll-gmp (gnat15Packages.gnatcoll-gmp)
- gnatPackages.gnatcoll-iconv (gnat15Packages.gnatcoll-iconv)
- gnatPackages.gnatcoll-lzma (gnat15Packages.gnatcoll-lzma)
- gnatPackages.gnatcoll-omp (gnat15Packages.gnatcoll-omp)
- gnatPackages.gnatcoll-postgres (gnat15Packages.gnatcoll-postgres)
- gnatPackages.gnatcoll-python3 (gnat15Packages.gnatcoll-python3)
- gnatPackages.gnatcoll-readline (gnat15Packages.gnatcoll-readline)
- gnatPackages.gnatcoll-sql (gnat15Packages.gnatcoll-sql)
- gnatPackages.gnatcoll-sqlite (gnat15Packages.gnatcoll-sqlite)
- gnatPackages.gnatcoll-syslog (gnat15Packages.gnatcoll-syslog)
- gnatPackages.gnatcoll-xref (gnat15Packages.gnatcoll-xref)
- gnatPackages.gnatcoll-zlib (gnat15Packages.gnatcoll-zlib)
- gnatPackages.gnatinspect (gnat15Packages.gnatinspect)
- gnatprove (gnatPackages.gnatprove)
- gnatPackages.gpr2 (gnat15Packages.gpr2)
- gprbuild (gnatPackages.gprbuild)
- gnatPackages.gprbuild-boot (gnat15Packages.gprbuild-boot)
- gnatPackages.xmlada (gnat15Packages.xmlada)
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
- powerjoular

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
   compilation of gpr2-pack_internal.ads failed
   compilation of gpr2-tree_internal-view_builder.adb failed
   compilation of gpr2-project_parser-registry.adb failed
   compilation of gpr2-project_parser-create.adb failed

gprbuild: *** compilation phase failed
make: *** [Makefile:177: build-lib-static] Error 4</pre>
