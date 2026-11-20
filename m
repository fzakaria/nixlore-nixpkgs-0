From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_19: 19rc2 -> 19.0
Date: Fri, 20 Nov 2026 10:30:41 +0000
Message-ID: <590556.c7037255576@nixpkgs.nixlore.dev>
In-Reply-To: <590556@nixpkgs.nixlore.dev>
References: <590556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590556#issuecomment-7037255576
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590556`
Commit: `909003da5e51672201ac3fca6fb4f747c155f414`

---
### `aarch64-darwin`

  ⏩ 16 packages marked as broken and skipped:

- postgresql19Packages.anonymizer
- postgresql19Packages.lantern
- postgresql19Packages.pg_auto_failover
- postgresql19Packages.pg_ed25519
- postgresql19Packages.pg_graphql
- postgresql19Packages.pg_search
- postgresql19Packages.pg_when
- postgresql19Packages.pglite_fusion
- postgresql19Packages.pgvectorscale
- postgresql19Packages.pgx_ulid
- postgresql19Packages.smlar
- postgresql19Packages.sqlite_fdw
- postgresql19Packages.timescaledb
- postgresql19Packages.timescaledb-apache
- postgresql19Packages.timescaledb_toolkit
- postgresql19Packages.vectorchord

  ❌ 8 packages failed to build:

- postgresql19Packages.apache_datasketches
- postgresql19Packages.omnigres
- postgresql19Packages.pg_duckdb
- postgresql19Packages.pg_similarity
- postgresql19Packages.pg_textsearch
- postgresql19Packages.repmgr
- postgresql19Packages.temporal_tables
- postgresql19Packages.pointcloud

  ✅ 67 packages built:

- postgresql15Packages.pg_bigm
- postgresql16Packages.tds_fdw
- postgresql17Packages.pg_bigm
- postgresql17Packages.pg_squeeze
- postgresql17Packages.rum
- postgresql17Packages.tds_fdw
- postgresqlPackages.pg_bigm (postgresql18Packages.pg_bigm)
- postgresqlPackages.pg_squeeze (postgresql18Packages.pg_squeeze)
- postgresqlPackages.rum (postgresql18Packages.rum)
- postgresqlPackages.tds_fdw (postgresql18Packages.tds_fdw)
- postgresql19Packages.age
- postgresql19Packages.h3-pg
- postgresql19Packages.hypopg
- postgresql19Packages.ip4r
- postgresql19Packages.jsonb_deep_sum
- postgresql16Packages.pg_bigm
- postgresql15Packages.rum
- postgresql19Packages.pg-semver
- postgresql19Packages.pg_background
- postgresql19Packages.pg_bigm
- postgresql19Packages.pg_byteamagic
- postgresql19Packages.pg_cron
- postgresql19Packages.pg_csv
- postgresql16Packages.rum
- postgresql15Packages.tds_fdw
- postgresql15Packages.pg_squeeze
- postgresql19Packages.periods
- postgresql19Packages.pg_net
- postgresql19Packages.pg_partman
- postgresql19Packages.pg_rational
- postgresql19Packages.pg_relusage
- postgresql19Packages.pg_repack
- postgresql19Packages.pg_hint_plan
- postgresql19Packages.pg_safeupdate
- postgresql19Packages.pg_squeeze
- postgresql19Packages.pg_ivm
- postgresql19Packages.pg_tle
- postgresql19Packages.pg_topn
- postgresql19Packages.pg_uuidv7
- postgresql19Packages.pgactive
- postgresql19Packages.pgaudit
- postgresql19Packages.pgddl
- postgresql19Packages.pgjwt
- postgresql16Packages.pg_squeeze
- postgresql19Packages.pg_hll
- postgresql19Packages.pgsodium
- postgresql19Packages.pgsql-http
- postgresql19Packages.pgtap
- postgresql19Packages.pgvector
- postgresql19Packages.plperl
- postgresql19Packages.plpgsql_check
- postgresql19Packages.plpython3
- postgresql19Packages.pgrouting
- postgresql19Packages.pltcl
- postgresql19Packages.pg_roaringbitmap
- postgresql19Packages.pgmq
- postgresql19Packages.rum
- postgresql19Packages.system_stats
- postgresql19Packages.tds_fdw
- postgresql19Packages.wal2json
- postgresql_19
- postgresql_19_jit
- postgresql19Packages.pg_libversion
- postgresql19Packages.pgroonga
- postgresql19Packages.plr
- postgresql19Packages.postgis
- postgresql19Packages.ogr_fdw

---

Error logs: `aarch64-darwin`

postgresql19Packages.apache_datasketches
<pre>src/cpc_sketch_pg_functions.c:30:16: warning: no previous extern declaration for non-static variable &#x27;CPC_DEFAULT_LG_K&#x27; [-Wmissing-variable-declarations]
   30 | const unsigned CPC_DEFAULT_LG_K = 11;
      |                ^
src/cpc_sketch_pg_functions.c:30:7: note: declare &#x27;static&#x27; if the variable is not intended to be used outside of this translation unit
   30 | const unsigned CPC_DEFAULT_LG_K = 11;
      |       ^
src/cpc_sketch_pg_functions.c:96:50: error: incompatible integer to pointer conversion passing &#x27;Datum&#x27; (aka &#x27;unsigned long long&#x27;) to parameter of type &#x27;const void *&#x27; [-Wint-conversion]
   96 |     cpc_sketch_update(stateptr-&gt;ptr, VARDATA_ANY(element), VARSIZE_ANY_EXHDR(element));
      |                                                  ^~~~~~~
/nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/varatt.h:487:25: note: passing argument to parameter &#x27;PTR&#x27; here
  487 | VARDATA_ANY(const void *PTR)
      |                         ^
src/cpc_sketch_pg_functions.c:96:78: error: incompatible integer to pointer conversion passing &#x27;Datum&#x27; (aka &#x27;unsigned long long&#x27;) to parameter of type &#x27;const void *&#x27; [-Wint-conversion]
   96 |     cpc_sketch_update(stateptr-&gt;ptr, VARDATA_ANY(element), VARSIZE_ANY_EXHDR(element));
      |                                                                              ^~~~~~~
/nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/varatt.h:473:31: note: passing argument to parameter &#x27;PTR&#x27; here
  473 | VARSIZE_ANY_EXHDR(const void *PTR)
      |                               ^
3 warnings and 2 errors generated.
make: *** [&lt;builtin&gt;: src/cpc_sketch_pg_functions.o] Error 1</pre>

postgresql19Packages.omnigres
<pre>[ 50%] Building C object _deps/h2o-build/CMakeFiles/h2o.dir/deps/brotli/c/enc/histogram.c.o
[ 50%] Building C object _deps/h2o-build/CMakeFiles/h2o.dir/deps/brotli/c/enc/metablock.c.o
[ 50%] Building C object _deps/h2o-build/CMakeFiles/h2o.dir/deps/brotli/c/enc/static_dict.c.o
[ 50%] Building C object _deps/h2o-build/CMakeFiles/h2o.dir/deps/brotli/c/enc/utf8_util.c.o
[ 50%] Building C object _deps/h2o-build/CMakeFiles/h2o.dir/lib/handler/compress/brotli.c.o
[ 50%] Building C object _deps/h2o-build/CMakeFiles/h2o.dir/deps/neverbleed/neverbleed.c.o
[ 50%] Building C object _deps/h2o-build/CMakeFiles/h2o.dir/src/main.c.o
[ 50%] Building C object _deps/h2o-build/CMakeFiles/h2o.dir/src/ssl.c.o
/nix/var/nix/builds/nix-2240-1230826958/source/deps/h2o/deps/neverbleed/neverbleed.c:1268:1: warning: unused label &#x27;Exit&#x27; [-Wunused-label]
 1268 | Exit:
      | ^~~~~
/nix/var/nix/builds/nix-2240-1230826958/source/deps/h2o/deps/neverbleed/neverbleed.c:1369:1: warning: unused label &#x27;Exit&#x27; [-Wunused-label]
 1369 | Exit:
      | ^~~~~
2 warnings generated.
[ 51%] Linking C executable h2o
[ 51%] Built target h2o
[ 51%] Linking C static library libpcre2-8.a
[ 51%] Built target pcre2-8-static
make: *** [Makefile:146: all] Error 2</pre>

postgresql19Packages.pg_duckdb
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/kp2wdj875lc66gwi0ncn180nf1ml34r2-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/bash GEN=ninja DUCKDB_BUILD=ReleaseStatic PG_CONFIG=/nix/store/byr142sfk878z2f197klbcf3r7inq1bz-pg_config/bin/pg_config DUCKDB_VERSION=v1.4.3-0-gd1dc88f950 EXTENSION_CONFIGS=/nix/store/2xbi75pg5sb0jnki73nqib4jqpwhyp7p-pg_duckdb_httpfs.cmake\;../pg_duckdb_extensions.cmake
Makefile.global:12: *** Maximum supported version of PostgreSQL is 18 (but have 19).  Stop.</pre>

postgresql19Packages.pg_similarity
<pre>hamming.c:47:10: error: use of undeclared identifier &#x27;pa&#x27;
   47 |         bits8           *pa, *pb;
      |                          ^~
hamming.c:47:15: error: use of undeclared identifier &#x27;pb&#x27;
   47 |         bits8           *pa, *pb;
      |                               ^~
hamming.c:69:2: error: use of undeclared identifier &#x27;pa&#x27;
   69 |         pa = VARBITS(a);
      |         ^~
hamming.c:70:2: error: use of undeclared identifier &#x27;pb&#x27;
   70 |         pb = VARBITS(b);
      |         ^~
hamming.c:74:8: error: use of undeclared identifier &#x27;pa&#x27;
   74 |                 n = *pa++ ^ *pb++;
      |                      ^~
hamming.c:74:16: error: use of undeclared identifier &#x27;pb&#x27;
   74 |                 n = *pa++ ^ *pb++;
      |                              ^~
7 errors generated.
make: *** [&lt;builtin&gt;: hamming.o] Error 1</pre>

postgresql19Packages.pg_textsearch
<pre>/nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/storage/bufpage.h:353:44: warning: unused parameter &#x27;page&#x27; [-Wunused-parameter]
  353 | PageValidateSpecialPointer(const PageData *page)
      |                                            ^
In file included from src/planner/hooks.c:27:
In file included from /nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/nodes/makefuncs.h:17:
In file included from /nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/nodes/execnodes.h:35:
/nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/lib/ilist.h:537:29: warning: unused parameter &#x27;head&#x27; [-Wunused-parameter]
  537 | dlist_next_node(dlist_head *head, dlist_node *node)
      |                             ^
/nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/lib/ilist.h:547:29: warning: unused parameter &#x27;head&#x27; [-Wunused-parameter]
  547 | dlist_prev_node(dlist_head *head, dlist_node *node)
      |                             ^
/nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/lib/ilist.h:1054:29: warning: unused parameter &#x27;head&#x27; [-Wunused-parameter]
 1054 | slist_next_node(slist_head *head, slist_node *node)
      |                             ^
src/planner/hooks.c:1963:15: error: use of undeclared identifier &#x27;INT_MAX&#x27;
 1963 |         if (count &gt;= INT_MAX - offset)
      |                      ^~~~~~~
4 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/planner/hooks.o] Error 1</pre>

postgresql19Packages.repmgr
<pre>  105 |         alignas(8) volatile uint64 value;
      |                 ^
/nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/port/atomics/generic-gcc.h:105:10: error: expected &#x27;)&#x27;
/nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/port/atomics/generic-gcc.h:105:9: note: to match this &#x27;(&#x27;
  105 |         alignas(8) volatile uint64 value;
      |                ^
/nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/port/atomics/generic-gcc.h:105:9: warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
  105 |         alignas(8) volatile uint64 value;
      |                ^
      |                  void
/nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/port/atomics/generic-gcc.h:105:12: error: expected &#x27;;&#x27; at end of declaration list
  105 |         alignas(8) volatile uint64 value;
      |                   ^
      |                   ;
/nix/store/j76fkxrfh6syh5ac79a8ydxzrbyislfk-postgresql-19.0-dev/include/server/port/atomics/generic-gcc.h:249:43: error: no member named &#x27;value&#x27; in &#x27;struct pg_atomic_uint64&#x27;
  249 |         return __atomic_compare_exchange_n(&amp;ptr-&gt;value, expected, newval, false,
      |                                             ~~~  ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
8 warnings and 20 errors generated.
make: *** [&lt;builtin&gt;: repmgr.o] Error 1</pre>

postgresql19Packages.temporal_tables
<pre>versioning.c:1097:13: error: use of undeclared identifier &#x27;ctl&#x27;
 1097 |                                                                    &amp;ctl,
      |                                                                     ^~~
versioning.c:1101:12: error: use of undeclared identifier &#x27;HASH_ALLOC&#x27;
 1101 |                                                                    HASH_ALLOC | HASH_ELEM | HASH_BLOBS
      |                                                                    ^~~~~~~~~~
versioning.c:1101:25: error: use of undeclared identifier &#x27;HASH_ELEM&#x27;
 1101 |                                                                    HASH_ALLOC | HASH_ELEM | HASH_BLOBS
      |                                                                                 ^~~~~~~~~
versioning.c:1101:37: error: use of undeclared identifier &#x27;HASH_BLOBS&#x27;
 1101 |                                                                    HASH_ALLOC | HASH_ELEM | HASH_BLOBS
      |                                                                                             ^~~~~~~~~~
versioning.c:1120:34: error: call to undeclared function &#x27;hash_search&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1120 |         entry = (VersioningHashEntry *) hash_search(versioning_cache,
      |                                         ^
versioning.c:1122:13: error: use of undeclared identifier &#x27;HASH_ENTER&#x27;
 1122 |                                                                                                 HASH_ENTER,
      |                                                                                                 ^~~~~~~~~~
6 warnings and 14 errors generated.
make: *** [&lt;builtin&gt;: versioning.o] Error 1</pre>

postgresql19Packages.pointcloud
<pre>      |                                              ^
      |                                               void
1 warning generated.
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wmissing-format-attribute -Wimplicit-fallthrough -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wstrict-prototypes -Wold-style-definition  -fvisibility=hidden -bundle -o pointcloud-1.2.dylib pc_inout.o pc_access.o pc_editor.o pc_pgsql.o -L/nix/store/dfalrx4kpkm17qgg09lsbmcmrd8zwsz1-postgresql-19.0-lib/lib  -isysroot /nix/store/dv782zq7nhscr843jljak8fvcqvv9a9a-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk   -L/nix/store/q217gdi35g06rhcpppcsfsgykb85hjwk-libxml2-2.15.4/lib -L/nix/store/hyl24x3lvgg72yvg873iw2jc03i75lym-lz4-1.10.0-lib/lib -L/nix/store/559fgq5j3aw9vkyv00gj0ql3qx2wplms-zstd-1.5.7/lib -Wl,-dead_strip_dylibs  -fvisibility=hidden ../lib/libpc.a ../lib/liblazperf.a -lstdc++ -lm -L/nix/store/q217gdi35g06rhcpppcsfsgykb85hjwk-libxml2-2.15.4/lib -lxml2 -liconv -lz -bundle_loader /nix/store/ckg76wxqiwsygk02n4h9m9cla8rf3283-postgresql-19.0/bin/postgres
sed -e &#x27;s/#POINTCLOUD_VERSION#/1.2.5/&#x27; \
         -e &#x27;s/#POINTCLOUD_VERSION_MAJOR#/1.2/&#x27; pointcloud.control.in &gt; pointcloud.control
/nix/store/g8ygy4cj8gizpf47cpycr64fpkimchc8-clang-wrapper-21.1.8/bin/cpp -traditional-cpp -w -P -I. pointcloud.sql.in | sed -e &#x27;s/#POINTCLOUD_VERSION#/1.2.5/&#x27; &gt; pointcloud--1.2.5.sql
cat pointcloud--1.2.5.sql | ../util/proc_upgrade.pl &gt; pointcloud--1.1.0--1.2.5.sql
cat pointcloud--1.2.5.sql | ../util/proc_upgrade.pl &gt; pointcloud--1.1.1--1.2.5.sql
cat pointcloud--1.2.5.sql | ../util/proc_upgrade.pl &gt; pointcloud--1.2.0--1.2.5.sql
cat pointcloud--1.2.5.sql | ../util/proc_upgrade.pl &gt; pointcloud--1.2.1--1.2.5.sql
cat pointcloud--1.2.5.sql | ../util/proc_upgrade.pl &gt; pointcloud--1.2.2--1.2.5.sql
cat pointcloud--1.2.5.sql | ../util/proc_upgrade.pl &gt; pointcloud--1.2.3--1.2.5.sql
cat pointcloud--1.2.5.sql | ../util/proc_upgrade.pl &gt; pointcloud--1.2.4--1.2.5.sql
/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/bash: line 1: 54115 Broken pipe: 13            cat pointcloud--1.2.5.sql
     54116 Segmentation fault: 11     | ../util/proc_upgrade.pl &gt; pointcloud--1.2.4--1.2.5.sql
make[1]: *** [Makefile:69: pointcloud--1.2.4--1.2.5.sql] Error 139
make[1]: *** Deleting file &#x27;pointcloud--1.2.4--1.2.5.sql&#x27;
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-2240-1230826989/source/pgsql&#x27;
make: *** [Makefile:4: all] Error 2</pre>
