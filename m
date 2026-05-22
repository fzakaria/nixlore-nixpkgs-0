From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnat16Packages.{gprbuild{,-boot},gnatcoll-core}: fix build
Date: Fri, 22 May 2026 20:28:18 +0000
Message-ID: <523094.c4522500830@nixpkgs.nixlore.dev>
In-Reply-To: <523094@nixpkgs.nixlore.dev>
References: <523094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523094#issuecomment-4522500830
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `x86_64-darwin` failures are existing failures
- `gnat16Packages.gpr2` is an existing failure
- `gnat15Packages.gpr2` is flaky AFAICT (cannot reproduce locally on `x86_64-linux` on a second run)
- Cannot reproduce the `gnat15Packages.gnatprove` failure locally either on `x86_64-linux`

## `nixpkgs-review` result for [#523094](https://github.com/NixOS/nixpkgs/pull/523094)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523094`
Commit: [`b1c835101181ef2a6f456363f298a7723d6ed7a3`](https://github.com/NixOS/nixpkgs/commit/b1c835101181ef2a6f456363f298a7723d6ed7a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1c835101181ef2a6f456363f298a7723d6ed7a3..pull/523094/head))
Merge: [`95ced85123c4e8d49a982913adea91c086b4d399`](https://github.com/NixOS/nixpkgs/commit/95ced85123c4e8d49a982913adea91c086b4d399)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/26305904223

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- gnat15Packages.gnatprove
- gnat15Packages.gpr2
- gnat16Packages.gpr2

  :white_check_mark: 70 packages built:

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

gnat15Packages.gpr2
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/rlr1p5yp3c3py2jq6w9aim9p3h0nhq72-gpr2-with-gprconfig_kb-25.0.tgz
source root is gpr
setting SOURCE_DATE_EPOCH to timestamp 1730300154 of file &quot;gpr/gpr2.gpr&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash prefix=\$\(out\) PROCESSORS=\$\(NIX_BUILD_CORES\) ENABLE_SHARED=yes GPR2_BUILD=release
cp ./kb/gpr2-kb-embedded.ads .build/kb
.build/kb/collect_kb -o .build/kb ./../gprconfig_kb/db
/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash: line 1: .build/kb/collect_kb: Permission denied
make: *** [Makefile:167: .build/kb/gpr2-kb-embedded.adb] Error 126</pre>

gnat16Packages.gpr2
<pre>gpr2-project-attribute-set.ads:158:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:158:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-project-attribute-set.ads:167:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:167:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type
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
   compilation of gpr2-project_parser-registry.adb failed

gprbuild: *** compilation phase failed
make: *** [Makefile:177: build-lib-static] Error 4</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- gnat15Packages.gnatprove
- gnat16Packages.gpr2

  :white_check_mark: 54 packages built:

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

gnat15Packages.gnatprove
<pre>   [Ada]          flow-analysis-antialiasing.adb
   [Ada]          flow-analysis-sanity.adb
   [Ada]          ce_fuzzer.adb
   [Ada]          ce_parsing.adb
   [Ada]          ce_utils.adb
   [Ada]          ce_values.adb
   [Ada]          flow_generated_globals-phase_1-write.adb
   [Ada]          spark2014vsn.adb
   [Ada]          flow_generated_globals-ali_serialization.ads
   [Ada]          ce_display.adb
   [Ada]          gnat2why-expr.adb
ce_parsing.adb:1076:22: warning: in instantiation at line 544 [-gnatw.a]
ce_parsing.adb:1076:22: warning: assertion will fail at run time [-gnatw.a]

   compilation of ce_parsing.adb failed

gprbuild: *** compilation phase failed
make[1]: *** [Makefile:75: build] Error 4
make[1]: Leaving directory &#x27;/build/source/gnat2why&#x27;
make: *** [Makefile:139: gnat2why] Error 2</pre>

gnat16Packages.gpr2
<pre>gpr2-project-attribute-set.ads:158:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:158:09: error: component &quot;Ref&quot; of type &quot;Constant_Reference_Type&quot; has limited type
gpr2-project-attribute-set.ads:167:09: error: completion of nonlimited type cannot be limited
gpr2-project-attribute-set.ads:167:09: error: component &quot;Ref&quot; of type &quot;Reference_Type&quot; has limited type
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
   compilation of gpr2-project_parser-registry.adb failed

gprbuild: *** compilation phase failed
make: *** [Makefile:177: build-lib-static] Error 4</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 73 packages failed to build:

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
- gnat16Packages.gpr2
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.xmlada

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
