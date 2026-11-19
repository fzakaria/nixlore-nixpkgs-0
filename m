From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_19: 19rc2 -> 19.0
Date: Thu, 19 Nov 2026 19:11:05 +0000
Message-ID: <590556.c7019402749@nixpkgs.nixlore.dev>
In-Reply-To: <590556@nixpkgs.nixlore.dev>
References: <590556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590556#issuecomment-7019402749
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590556 --tests`
Commit: `7a917a68acb83d30b262d746eb2b202731135c77`

---
### `x86_64-linux`

  ❌ 26 packages failed to build:

- postgresql19Packages.apache_datasketches.tests.extension
- postgresql19Packages.omnigres
- postgresql19Packages.omnigres.tests.extension
- postgresql19Packages.apache_datasketches
- postgresql19Packages.pg_bigm
- postgresql19Packages.pg_duckdb
- postgresql19Packages.pg_duckdb.tests.extension
- postgresql19Packages.pg_graphql
- postgresql19Packages.pg_similarity
- postgresql19Packages.pg_squeeze
- postgresql19Packages.pg_squeeze.tests.extension
- postgresql19Packages.pg_textsearch
- postgresql19Packages.pg_textsearch.tests.extension
- postgresql19Packages.pg_when
- postgresql19Packages.pg_when.tests.extension
- postgresql19Packages.pgactive
- postgresql19Packages.pgactive.tests.extension
- postgresql19Packages.pg_search
- postgresql19Packages.pglite_fusion
- postgresql19Packages.pglite_fusion.tests.extension
- postgresql19Packages.pgx_ulid
- postgresql19Packages.rum
- postgresql19Packages.rum.tests.extension
- postgresql19Packages.tds_fdw
- postgresql19Packages.temporal_tables
- postgresql19Packages.repmgr

  ✅ 31 tests built:

- postgresql19Packages.age.tests
- postgresql19Packages.ip4r.tests.extension
- postgresql19Packages.pg-semver.tests.extension
- postgresql19Packages.pg_byteamagic.tests.extension
- postgresql19Packages.pg_repack.tests.extension
- postgresql19Packages.pg_repack.tests.version
- postgresql19Packages.h3-pg.tests.extension
- postgresql19Packages.pgddl.tests.extension
- postgresql19Packages.pgjwt.tests.extension
- postgresql19Packages.pgsodium.tests.extension
- postgresql19Packages.pgtap.tests.extension
- postgresql19Packages.plpgsql_check.tests.extension
- postgresql19Packages.pgroonga.tests.regression
- postgresql19Packages.plperl.tests.extension
- postgresql19Packages.plpython3.tests.extension
- postgresql19Packages.pltcl.tests.extension
- postgresql19Packages.tsja.tests.extension
- postgresql_19.tests.pkg-config (postgresql_19_jit.tests.pkg-config)
- postgresql19Packages.pointcloud.tests.extension
- postgresql19Packages.postgis.tests.extension
- postgresql19Packages.pgjwt.tests.pgjwt
- postgresql19Packages.anonymizer.tests
- postgresql19Packages.plr.tests.extension
- postgresql_19.tests.postgresql-jit (postgresql_19_jit.tests.postgresql-jit)
- postgresql_19.tests.postgresql.postgresql-backup-all (postgresql_19_jit.tests.postgresql.postgresql-backup-all)
- postgresql19Packages.wal2json.tests
- postgresql_19.tests.postgresql.postgresql-clauses (postgresql_19_jit.tests.postgresql.postgresql-clauses)
- postgresql_19.tests.postgresql.postgresql (postgresql_19_jit.tests.postgresql.postgresql)
- postgresql_19.tests.postgresql-wal-receiver (postgresql_19_jit.tests.postgresql-wal-receiver)
- postgresql_19.tests.postgresql-tls-client-cert (postgresql_19_jit.tests.postgresql-tls-client-cert)
- postgresql_19.tests.postgresql-replication (postgresql_19_jit.tests.postgresql-replication)

  ✅ 50 packages built:

- postgresql19Packages.age
- postgresql19Packages.h3-pg
- postgresql19Packages.hypopg
- postgresql19Packages.ip4r
- postgresql19Packages.jsonb_deep_sum
- postgresql19Packages.anonymizer
- postgresql19Packages.periods
- postgresql19Packages.pg_background
- postgresql19Packages.pg_byteamagic
- postgresql19Packages.pg_cron
- postgresql19Packages.pg_csv
- postgresql19Packages.pg_hint_plan
- postgresql19Packages.pg_hll
- postgresql19Packages.pg_ivm
- postgresql19Packages.pg_libversion
- postgresql19Packages.pg_net
- postgresql19Packages.pg_partman
- postgresql19Packages.pg_rational
- postgresql19Packages.pg_relusage
- postgresql19Packages.pg_repack
- postgresql19Packages.pg_roaringbitmap
- postgresql19Packages.pg_safeupdate
- postgresql19Packages.pg_tle
- postgresql19Packages.pg_topn
- postgresql19Packages.pg_uuidv7
- postgresql19Packages.pgaudit
- postgresql19Packages.pgddl
- postgresql19Packages.pgjwt
- postgresql19Packages.pgmq
- postgresql19Packages.pg-semver
- postgresql19Packages.pg-gvm
- postgresql19Packages.pgrouting
- postgresql19Packages.pgsodium
- postgresql19Packages.pgsql-http
- postgresql19Packages.pgtap
- postgresql19Packages.pgvector
- postgresql19Packages.plperl
- postgresql19Packages.pgroonga
- postgresql19Packages.plpgsql_check
- postgresql19Packages.plpython3
- postgresql19Packages.pointcloud
- postgresql19Packages.pltcl
- postgresql19Packages.plr
- postgresql19Packages.system_stats
- postgresql19Packages.tsja
- postgresql19Packages.wal2json
- postgresql19Packages.postgis
- postgresql_19
- postgresql_19_jit
- postgresql19Packages.ogr_fdw

---
### `aarch64-linux`

  ❌ 26 packages failed to build:

- postgresql19Packages.pg_bigm
- postgresql19Packages.pg_graphql
- postgresql19Packages.apache_datasketches
- postgresql19Packages.apache_datasketches.tests.extension
- postgresql19Packages.omnigres
- postgresql19Packages.omnigres.tests.extension
- postgresql19Packages.pg_similarity
- postgresql19Packages.pg_squeeze
- postgresql19Packages.pg_textsearch
- postgresql19Packages.pg_textsearch.tests.extension
- postgresql19Packages.pg_squeeze.tests.extension
- postgresql19Packages.pg_when
- postgresql19Packages.pg_when.tests.extension
- postgresql19Packages.pgactive
- postgresql19Packages.pgactive.tests.extension
- postgresql19Packages.pg_search
- postgresql19Packages.pg_duckdb
- postgresql19Packages.pg_duckdb.tests.extension
- postgresql19Packages.pglite_fusion
- postgresql19Packages.pglite_fusion.tests.extension
- postgresql19Packages.pgx_ulid
- postgresql19Packages.repmgr
- postgresql19Packages.rum
- postgresql19Packages.rum.tests.extension
- postgresql19Packages.tds_fdw
- postgresql19Packages.temporal_tables

  ✅ 31 tests built:

- postgresql19Packages.age.tests
- postgresql19Packages.ip4r.tests.extension
- postgresql19Packages.pg-semver.tests.extension
- postgresql19Packages.pg_byteamagic.tests.extension
- postgresql19Packages.pg_repack.tests.version
- postgresql19Packages.pg_repack.tests.extension
- postgresql19Packages.pgddl.tests.extension
- postgresql19Packages.pgjwt.tests.extension
- postgresql19Packages.pgsodium.tests.extension
- postgresql19Packages.pgtap.tests.extension
- postgresql19Packages.plperl.tests.extension
- postgresql19Packages.plpgsql_check.tests.extension
- postgresql19Packages.plpython3.tests.extension
- postgresql19Packages.pltcl.tests.extension
- postgresql19Packages.pgroonga.tests.regression
- postgresql19Packages.anonymizer.tests
- postgresql19Packages.tsja.tests.extension
- postgresql_19.tests.pkg-config (postgresql_19_jit.tests.pkg-config)
- postgresql19Packages.pgjwt.tests.pgjwt
- postgresql_19.tests.postgresql-wal-receiver (postgresql_19_jit.tests.postgresql-wal-receiver)
- postgresql19Packages.wal2json.tests
- postgresql19Packages.pointcloud.tests.extension
- postgresql19Packages.postgis.tests.extension
- postgresql19Packages.h3-pg.tests.extension
- postgresql_19.tests.postgresql.postgresql (postgresql_19_jit.tests.postgresql.postgresql)
- postgresql_19.tests.postgresql-jit (postgresql_19_jit.tests.postgresql-jit)
- postgresql_19.tests.postgresql.postgresql-backup-all (postgresql_19_jit.tests.postgresql.postgresql-backup-all)
- postgresql_19.tests.postgresql-replication (postgresql_19_jit.tests.postgresql-replication)
- postgresql_19.tests.postgresql-tls-client-cert (postgresql_19_jit.tests.postgresql-tls-client-cert)
- postgresql_19.tests.postgresql.postgresql-clauses (postgresql_19_jit.tests.postgresql.postgresql-clauses)
- postgresql19Packages.plr.tests.extension

  ✅ 50 packages built:

- postgresql19Packages.age
- postgresql19Packages.pg-semver
- postgresql19Packages.ip4r
- postgresql19Packages.jsonb_deep_sum
- postgresql19Packages.hypopg
- postgresql19Packages.pg_background
- postgresql19Packages.periods
- postgresql19Packages.pg_byteamagic
- postgresql19Packages.h3-pg
- postgresql19Packages.pg_cron
- postgresql19Packages.pg_csv
- postgresql19Packages.anonymizer
- postgresql19Packages.pg_hint_plan
- postgresql19Packages.pg_hll
- postgresql19Packages.pg_ivm
- postgresql19Packages.pg-gvm
- postgresql19Packages.pg_net
- postgresql19Packages.pg_partman
- postgresql19Packages.pg_rational
- postgresql19Packages.pg_repack
- postgresql19Packages.pg_libversion
- postgresql19Packages.pg_roaringbitmap
- postgresql19Packages.pg_relusage
- postgresql19Packages.pg_safeupdate
- postgresql19Packages.pg_topn
- postgresql19Packages.pg_uuidv7
- postgresql19Packages.pg_tle
- postgresql19Packages.pgaudit
- postgresql19Packages.pgjwt
- postgresql19Packages.pgddl
- postgresql19Packages.pgmq
- postgresql19Packages.pgsodium
- postgresql19Packages.pgrouting
- postgresql19Packages.pgsql-http
- postgresql19Packages.pgtap
- postgresql19Packages.pgvector
- postgresql19Packages.plperl
- postgresql19Packages.plpgsql_check
- postgresql19Packages.plpython3
- postgresql19Packages.pgroonga
- postgresql19Packages.pltcl
- postgresql19Packages.pointcloud
- postgresql19Packages.system_stats
- postgresql19Packages.tsja
- postgresql19Packages.wal2json
- postgresql_19
- postgresql19Packages.postgis
- postgresql_19_jit
- postgresql19Packages.ogr_fdw
- postgresql19Packages.plr

---
### `aarch64-darwin`

  ⏩ 24 packages marked as broken and skipped:

- postgresql19Packages.apache_datasketches.tests.extension
- postgresql19Packages.ip4r.tests.extension
- postgresql19Packages.h3-pg.tests.extension
- postgresql19Packages.omnigres.tests.extension
- postgresql19Packages.pg_byteamagic.tests.extension
- postgresql19Packages.pg-semver.tests.extension
- postgresql19Packages.pg_duckdb.tests.extension
- postgresql19Packages.pg_repack.tests.extension
- postgresql19Packages.pg_squeeze.tests.extension
- postgresql19Packages.pg_textsearch.tests.extension
- postgresql19Packages.pgddl.tests.extension
- postgresql19Packages.pgjwt.tests.extension
- postgresql19Packages.pgactive.tests.extension
- postgresql19Packages.pgsodium.tests.extension
- postgresql19Packages.pgtap.tests.extension
- postgresql19Packages.plpgsql_check.tests.extension
- postgresql19Packages.plpython3.tests.extension
- postgresql19Packages.pltcl.tests.extension
- postgresql19Packages.pointcloud.tests.extension
- postgresql19Packages.postgis.tests.extension
- postgresql19Packages.pgjwt.tests.pgjwt
- postgresql19Packages.plperl.tests.extension
- postgresql19Packages.plr.tests.extension
- postgresql19Packages.rum.tests.extension

  ❌ 21 packages failed to build:

- postgresql19Packages.age.tests
- postgresql19Packages.pg_bigm
- postgresql19Packages.pg_squeeze
- postgresql19Packages.pgactive
- postgresql19Packages.pg_textsearch
- postgresql19Packages.apache_datasketches
- postgresql19Packages.rum
- postgresql19Packages.repmgr
- postgresql19Packages.temporal_tables
- postgresql19Packages.tds_fdw
- postgresql19Packages.omnigres
- postgresql19Packages.pg_similarity
- postgresql19Packages.pg_duckdb
- postgresql_19.tests.postgresql-jit (postgresql_19_jit.tests.postgresql-jit)
- postgresql_19.tests.postgresql.postgresql-backup-all (postgresql_19_jit.tests.postgresql.postgresql-backup-all)
- postgresql_19.tests.postgresql.postgresql-clauses (postgresql_19_jit.tests.postgresql.postgresql-clauses)
- postgresql_19.tests.postgresql-wal-receiver (postgresql_19_jit.tests.postgresql-wal-receiver)
- postgresql19Packages.wal2json.tests
- postgresql_19.tests.postgresql.postgresql (postgresql_19_jit.tests.postgresql.postgresql)
- postgresql_19.tests.postgresql-tls-client-cert (postgresql_19_jit.tests.postgresql-tls-client-cert)
- postgresql_19.tests.postgresql-replication (postgresql_19_jit.tests.postgresql-replication)

  ✅ 3 tests built:

- postgresql19Packages.pg_repack.tests.version
- postgresql_19.tests.pkg-config (postgresql_19_jit.tests.pkg-config)
- postgresql19Packages.pgroonga.tests.regression

  ✅ 47 packages built:

- postgresql19Packages.jsonb_deep_sum
- postgresql19Packages.h3-pg
- postgresql19Packages.hypopg
- postgresql19Packages.pg_byteamagic
- postgresql19Packages.age
- postgresql19Packages.pg_csv
- postgresql19Packages.pg-semver
- postgresql19Packages.pg_hll
- postgresql19Packages.pg_cron
- postgresql19Packages.pg_hint_plan
- postgresql19Packages.pg_repack
- postgresql19Packages.pg_ivm
- postgresql19Packages.pg_background
- postgresql19Packages.pg_roaringbitmap
- postgresql19Packages.pg_tle
- postgresql19Packages.pg_safeupdate
- postgresql19Packages.pgaudit
- postgresql19Packages.pg_uuidv7
- postgresql19Packages.pg_topn
- postgresql19Packages.pg_relusage
- postgresql19Packages.pg_rational
- postgresql19Packages.pg_partman
- postgresql19Packages.pgmq
- postgresql19Packages.plpython3
- postgresql19Packages.periods
- postgresql19Packages.pltcl
- postgresql19Packages.ip4r
- postgresql19Packages.pg_libversion
- postgresql19Packages.pgsodium
- postgresql19Packages.pgjwt
- postgresql19Packages.pgvector
- postgresql19Packages.pgddl
- postgresql19Packages.pg_net
- postgresql19Packages.pgsql-http
- postgresql19Packages.wal2json
- postgresql19Packages.pgrouting
- postgresql19Packages.plpgsql_check
- postgresql19Packages.pgtap
- postgresql_19_jit
- postgresql19Packages.system_stats
- postgresql_19
- postgresql19Packages.plperl
- postgresql19Packages.pointcloud
- postgresql19Packages.pgroonga
- postgresql19Packages.ogr_fdw
- postgresql19Packages.postgis
- postgresql19Packages.plr

---

Error logs: `x86_64-linux`

postgresql19Packages.omnigres
<pre> 2210 |             DH_free(dh);
      |             ^
/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/dh.h:211:1: note: &#x27;DH_free&#x27; has been explicitly marked deprecated here
  211 | OSSL_DEPRECATEDIN_3_0 void DH_free(DH *dh);
      | ^
/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/macros.h:217:31: note: expanded from macro &#x27;OSSL_DEPRECATEDIN_3_0&#x27;
  217 | #define OSSL_DEPRECATEDIN_3_0 OSSL_DEPRECATED(3.0)
      |                               ^
/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/macros.h:61:47: note: expanded from macro &#x27;OSSL_DEPRECATED&#x27;
   61 | #define OSSL_DEPRECATED(since) __attribute__((deprecated))
      |                                               ^
2 warnings generated.
[ 78%] Linking C executable h2o
[ 78%] Built target h2o
[ 78%] Linking C static library libpcre2-8.a
[ 78%] Built target pcre2-8-static
4 warnings generated.
[ 78%] Linking CXX executable inja
[ 78%] Built target inja
make: *** [Makefile:146: all] Error 2</pre>

postgresql19Packages.apache_datasketches
<pre>src/cpc_sketch_pg_functions.c:30:16: warning: no previous extern declaration for non-static variable &#x27;CPC_DEFAULT_LG_K&#x27; [-Wmissing-variable-declarations]
   30 | const unsigned CPC_DEFAULT_LG_K = 11;
      |                ^
src/cpc_sketch_pg_functions.c:30:7: note: declare &#x27;static&#x27; if the variable is not intended to be used outside of this translation unit
   30 | const unsigned CPC_DEFAULT_LG_K = 11;
      |       ^
src/cpc_sketch_pg_functions.c:96:50: error: incompatible integer to pointer conversion passing &#x27;Datum&#x27; (aka &#x27;unsigned long&#x27;) to parameter of type &#x27;const void *&#x27; [-Wint-conversion]
   96 |     cpc_sketch_update(stateptr-&gt;ptr, VARDATA_ANY(element), VARSIZE_ANY_EXHDR(element));
      |                                                  ^~~~~~~
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/varatt.h:487:25: note: passing argument to parameter &#x27;PTR&#x27; here
  487 | VARDATA_ANY(const void *PTR)
      |                         ^
src/cpc_sketch_pg_functions.c:96:78: error: incompatible integer to pointer conversion passing &#x27;Datum&#x27; (aka &#x27;unsigned long&#x27;) to parameter of type &#x27;const void *&#x27; [-Wint-conversion]
   96 |     cpc_sketch_update(stateptr-&gt;ptr, VARDATA_ANY(element), VARSIZE_ANY_EXHDR(element));
      |                                                                              ^~~~~~~
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/varatt.h:473:31: note: passing argument to parameter &#x27;PTR&#x27; here
  473 | VARSIZE_ANY_EXHDR(const void *PTR)
      |                               ^
3 warnings and 2 errors generated.
make: *** [&lt;builtin&gt;: src/cpc_sketch_pg_functions.o] Error 1</pre>

postgresql19Packages.pg_bigm
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash USE_PGXS=1
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wmissing-format-attribute -Wimplicit-fallthrough -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wstrict-prototypes -Wold-style-definition -fPIC -fvisibility=hidden -I. -I./ -I/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server -I/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/internal -D_GNU_SOURCE  -I/nix/store/y20xzn5n8gaa6ax0ndk4d7wnm0h2wb4b-libxml2-2.15.4-dev/include/libxml2 -I/nix/store/rvqr4bmi5n8h3qp9rg3gb3m8ng4zmmz9-lz4-1.10.0-dev/include -I/nix/store/34mc2s7mv2gp2zahqi25ssqj2ajcyakb-zstd-1.5.7-dev/include -I/nix/store/shcyzn15cszh8p782ji8vcmn0d26qs99-icu4c-78.3-dev/include -I/nix/store/shl296qdmivhy3zsaxil2mk1ql06nn63-numactl-2.0.18-dev/include -I/nix/store/xl46abc5rw956pz2c2vp7nc4msm3gf50-liburing-2.14-dev/include  -c -o bigm_op.o bigm_op.c
bigm_op.c:177:19: error: use of undeclared identifier &#x27;database_ctype_is_c&#x27;
  177 |         if (clen == 1 || database_ctype_is_c)
      |                          ^~~~~~~~~~~~~~~~~~~
bigm_op.c:180:2: error: call to undeclared function &#x27;char2wchar&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  180 |         char2wchar(character, WC_BUF_LEN, ptr, clen, mylocale);
      |         ^
bigm_op.c:180:2: note: did you mean &#x27;wchar2char&#x27;?
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/utils/pg_locale.h:233:15: note: &#x27;wchar2char&#x27; declared here
  233 | extern size_t wchar2char(char *to, const wchar_t *from, size_t tolen,
      |               ^
2 errors generated.
make: *** [&lt;builtin&gt;: bigm_op.o] Error 1</pre>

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
build flags: SHELL=/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash GEN=ninja DUCKDB_BUILD=ReleaseStatic PG_CONFIG=/nix/store/qf9bgxab85nl5q00fmnc4vz3m7a8spgs-pg_config/bin/pg_config DUCKDB_VERSION=v1.4.3-0-gd1dc88f950 EXTENSION_CONFIGS=/nix/store/n393cdggkcwdqclckrcbx9f8hilmp3kj-pg_duckdb_httpfs.cmake\;../pg_duckdb_extensions.cmake
Makefile.global:12: *** Maximum supported version of PostgreSQL is 18 (but have 19).  Stop.</pre>

postgresql19Packages.pg_graphql
<pre>2026-11-19 18:57:09.338 GMT [108] LOG:  database system is ready to accept connections
 done
server started
2026-11-19 18:57:09.417 GMT [118] ERROR:  role &quot;nixbld&quot; already exists
2026-11-19 18:57:09.417 GMT [118] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2026-11-19 18:57:09.420 GMT [108] LOG:  received fast shutdown request
2026-11-19 18:57:09.421 GMT [108] LOG:  aborting any active transactions
2026-11-19 18:57:09.422 GMT [108] LOG:  background worker &quot;logical replication launcher&quot; (PID 116) exited with exit code 1
2026-11-19 18:57:09.423 GMT [111] LOG:  shutting down
2026-11-19 18:57:09.424 GMT [111] LOG:  checkpoint starting: shutdown fast
2026-11-19 18:57:09.437 GMT [111] LOG:  checkpoint complete: shutdown fast: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.005 s, total=0.015 s; sync files=2, longest=0.003 s, average=0.003 s; distance=0 kB, estimate=0 kB; lsn=0/01763950, redo lsn=0/01763950
2026-11-19 18:57:09.449 GMT [108] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg19&quot;) and `pg_config` from /nix/store/qf9bgxab85nl5q00fmnc4vz3m7a8spgs-pg_config/bin/pg_config
    Building extension with features  pg19
     Running command &quot;/nix/store/c2ii5nkzv440xj9igxsd49i8f5y2vr6f-cargo-1.99.1/bin/cargo&quot; &quot;rustc&quot; &quot;--lib&quot; &quot;--manifest-path&quot; &quot;/build/source/Cargo.toml&quot; &quot;--release&quot; &quot;--features&quot; &quot; pg19&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;32&quot; &quot;--&quot; &quot;-C&quot; &quot;link-arg=-Wl,--no-gc-sections&quot;
error: the package &#x27;pg_graphql&#x27; does not contain this feature: pg19
help: there are similarly named features: pg14, pg15, pg16, pg17, pg18</pre>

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

postgresql19Packages.pg_squeeze
<pre>pgstatapprox.c:210:32: error: too few arguments to function call, expected 5, have 4
  207 |         stat-&gt;tuple_count = vac_estimate_reltuples(rel,
      |                             ~~~~~~~~~~~~~~~~~~~~~~
  208 |                                                                                            nblocks,
  209 |                                                                                            scanned,
  210 |                                                                                            stat-&gt;tuple_count);
      |                                                                                                             ^
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/commands/vacuum.h:371:15: note: &#x27;vac_estimate_reltuples&#x27; declared here
  371 | extern double vac_estimate_reltuples(Relation relation,
      |               ^                      ~~~~~~~~~~~~~~~~~~
  372 |                                                                          BlockNumber total_pages,
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~~
  373 |                                                                          BlockNumber scanned_pages,
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~~~~
  374 |                                                                          BlockNumber scanned_new_pages,
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  375 |                                                                          double scanned_tuples);
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: pgstatapprox.o] Error 1</pre>

postgresql19Packages.pg_textsearch
<pre>/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/storage/bufpage.h:353:44: warning: unused parameter &#x27;page&#x27; [-Wunused-parameter]
  353 | PageValidateSpecialPointer(const PageData *page)
      |                                            ^
In file included from src/planner/hooks.c:27:
In file included from /nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/nodes/makefuncs.h:17:
In file included from /nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/nodes/execnodes.h:35:
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/lib/ilist.h:537:29: warning: unused parameter &#x27;head&#x27; [-Wunused-parameter]
  537 | dlist_next_node(dlist_head *head, dlist_node *node)
      |                             ^
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/lib/ilist.h:547:29: warning: unused parameter &#x27;head&#x27; [-Wunused-parameter]
  547 | dlist_prev_node(dlist_head *head, dlist_node *node)
      |                             ^
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/lib/ilist.h:1054:29: warning: unused parameter &#x27;head&#x27; [-Wunused-parameter]
 1054 | slist_next_node(slist_head *head, slist_node *node)
      |                             ^
src/planner/hooks.c:1963:15: error: use of undeclared identifier &#x27;INT_MAX&#x27;
 1963 |         if (count &gt;= INT_MAX - offset)
      |                      ^~~~~~~
4 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/planner/hooks.o] Error 1</pre>

postgresql19Packages.pg_when
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pg_when-0.1.10-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pgactive
<pre>clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wmissing-format-attribute -Wimplicit-fallthrough -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wstrict-prototypes -Wold-style-definition -fPIC -fvisibility=hidden -I.//include -I.//src/compat/19 -I/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include -Wall -Wmissing-prototypes -Wmissing-declarations  -I. -I./ -I/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server -I/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/internal -D_GNU_SOURCE  -I/nix/store/y20xzn5n8gaa6ax0ndk4d7wnm0h2wb4b-libxml2-2.15.4-dev/include/libxml2 -I/nix/store/rvqr4bmi5n8h3qp9rg3gb3m8ng4zmmz9-lz4-1.10.0-dev/include -I/nix/store/34mc2s7mv2gp2zahqi25ssqj2ajcyakb-zstd-1.5.7-dev/include -I/nix/store/shcyzn15cszh8p782ji8vcmn0d26qs99-icu4c-78.3-dev/include -I/nix/store/shl296qdmivhy3zsaxil2mk1ql06nn63-numactl-2.0.18-dev/include -I/nix/store/xl46abc5rw956pz2c2vp7nc4msm3gf50-liburing-2.14-dev/include  -c -o src/pgactive_init_copy.o src/pgactive_init_copy.c
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wmissing-format-attribute -Wimplicit-fallthrough -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wstrict-prototypes -Wold-style-definition -fPIC -fvisibility=hidden src/pgactive_init_copy.o src/pgactive_common.o -L/nix/store/a2gj822v08clk8msbw45ik0cpxwwvvdx-postgresql-19.0-lib/lib    -L/nix/store/wa7a9r7b6asfir8r8wdp7wbzx3dj8qhm-libxml2-2.15.4/lib -L/nix/store/2f32l9p6dchas8d1gbybzqvx2mnfinww-lz4-1.10.0-lib/lib -L/nix/store/2a69456iqj6rzzc2ys7l2yypsv1w6l5m-zstd-1.5.7/lib -Wl,--as-needed -Wl,-rpath,&#x27;/nix/store/a2gj822v08clk8msbw45ik0cpxwwvvdx-postgresql-19.0-lib/lib&#x27;,--enable-new-dtags  -lpgcommon -lpgport -lzstd -llz4 -lxml2 -lpam -lssl -lcrypto -lgssapi_krb5 -lz -lreadline -lm -lnuma   -L/nix/store/a2gj822v08clk8msbw45ik0cpxwwvvdx-postgresql-19.0-lib/lib -lpq -o pgactive_init_copy
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wmissing-format-attribute -Wimplicit-fallthrough -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wstrict-prototypes -Wold-style-definition -fPIC -fvisibility=hidden -I.//include -I.//src/compat/19 -I/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include -Wall -Wmissing-prototypes -Wmissing-declarations  -I. -I./ -I/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server -I/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/internal -D_GNU_SOURCE  -I/nix/store/y20xzn5n8gaa6ax0ndk4d7wnm0h2wb4b-libxml2-2.15.4-dev/include/libxml2 -I/nix/store/rvqr4bmi5n8h3qp9rg3gb3m8ng4zmmz9-lz4-1.10.0-dev/include -I/nix/store/34mc2s7mv2gp2zahqi25ssqj2ajcyakb-zstd-1.5.7-dev/include -I/nix/store/shcyzn15cszh8p782ji8vcmn0d26qs99-icu4c-78.3-dev/include -I/nix/store/shl296qdmivhy3zsaxil2mk1ql06nn63-numactl-2.0.18-dev/include -I/nix/store/xl46abc5rw956pz2c2vp7nc4msm3gf50-liburing-2.14-dev/include  -c -o src/compat/19/pg_dump/pg_dump.o src/compat/19/pg_dump/pg_dump.c
src/compat/19/pg_dump/pg_dump.c:1858:36: error: use of undeclared identifier &#x27;RELKIND_PROPGRAPH&#x27;
 1858 |                                                   RELKIND_PARTITIONED_TABLE, RELKIND_PROPGRAPH);
      |                                                                              ^~~~~~~~~~~~~~~~~
src/compat/19/pg_dump/pg_dump.c:3039:25: error: use of undeclared identifier &#x27;RELKIND_PROPGRAPH&#x27;
 3039 |         if (tbinfo-&gt;relkind == RELKIND_PROPGRAPH)
      |                                ^~~~~~~~~~~~~~~~~
src/compat/19/pg_dump/pg_dump.c:7637:29: error: use of undeclared identifier &#x27;RELKIND_PROPGRAPH&#x27;
 7637 |                 if (tblinfo[i].relkind == RELKIND_PROPGRAPH &amp;&amp;
      |                                           ^~~~~~~~~~~~~~~~~
src/compat/19/pg_dump/pg_dump.c:17078:9: error: use of undeclared identifier &#x27;RELKIND_PROPGRAPH&#x27;
 17078 |                         case RELKIND_PROPGRAPH:
       |                              ^~~~~~~~~~~~~~~~~
src/compat/19/pg_dump/pg_dump.c:17355:30: error: use of undeclared identifier &#x27;RELKIND_PROPGRAPH&#x27;
 17355 |         else if (tbinfo-&gt;relkind == RELKIND_PROPGRAPH)
       |                                     ^~~~~~~~~~~~~~~~~
5 errors generated.
make: *** [&lt;builtin&gt;: src/compat/19/pg_dump/pg_dump.o] Error 1</pre>

postgresql19Packages.pg_search
<pre>2026-11-19 18:57:19.585 GMT [112] LOG:  database system is ready to accept connections
 done
server started
2026-11-19 18:57:19.660 GMT [122] ERROR:  role &quot;nixbld&quot; already exists
2026-11-19 18:57:19.660 GMT [122] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2026-11-19 18:57:19.661 GMT [112] LOG:  received fast shutdown request
2026-11-19 18:57:19.662 GMT [112] LOG:  aborting any active transactions
2026-11-19 18:57:19.665 GMT [112] LOG:  background worker &quot;logical replication launcher&quot; (PID 120) exited with exit code 1
2026-11-19 18:57:19.665 GMT [115] LOG:  shutting down
2026-11-19 18:57:19.666 GMT [115] LOG:  checkpoint starting: shutdown fast
2026-11-19 18:57:19.676 GMT [115] LOG:  checkpoint complete: shutdown fast: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.003 s, total=0.011 s; sync files=2, longest=0.002 s, average=0.002 s; distance=0 kB, estimate=0 kB; lsn=0/01763950, redo lsn=0/01763950
2026-11-19 18:57:19.688 GMT [112] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg19&quot;) and `pg_config` from /nix/store/qf9bgxab85nl5q00fmnc4vz3m7a8spgs-pg_config/bin/pg_config
    Building extension with features  deferred_wal pg19
     Running command &quot;/nix/store/c2ii5nkzv440xj9igxsd49i8f5y2vr6f-cargo-1.99.1/bin/cargo&quot; &quot;rustc&quot; &quot;--lib&quot; &quot;--package&quot; &quot;pg_search&quot; &quot;--release&quot; &quot;--features&quot; &quot; deferred_wal pg19&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;32&quot; &quot;--&quot; &quot;-C&quot; &quot;link-arg=-Wl,--no-gc-sections&quot;
error: the package &#x27;pg_search&#x27; does not contain this feature: pg19
help: there are similarly named features: pg15, pg16, pg17, pg18</pre>

postgresql19Packages.pglite_fusion
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pglite_fusion-0.0.7-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pgx_ulid
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pgx_ulid-0.2.3-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.rum
<pre>src/rum.h:1077:19: warning: arithmetic on a pointer to void is a GNU extension [-Wgnu-pointer-arith]
 1077 |                 ptr = (Pointer) att_addlength_pointer(ptr, attr-&gt;attlen, ptr);
      |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/access/tupmacs.h:450:16: note: expanded from macro &#x27;att_addlength_pointer&#x27;
  450 |                 (cur_offset) + (strlen((const char *) (attptr)) + 1) \
      |                 ~~~~~~~~~~~~ ^
src/rumsort.c:503:26: error: incomplete definition of type &#x27;MinimalTupleData&#x27; (aka &#x27;struct MinimalTupleData&#x27;)
  503 |                 tuplen = MAXALIGN(tuple-&gt;t_len);
      |                                   ~~~~~^
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/access/htup.h:25:16: note: forward declaration of &#x27;struct MinimalTupleData&#x27;
   25 | typedef struct MinimalTupleData MinimalTupleData;
      |                ^
src/rumsort.c:533:26: error: incomplete definition of type &#x27;MinimalTupleData&#x27; (aka &#x27;struct MinimalTupleData&#x27;)
  533 |                 tuplen = MAXALIGN(tuple-&gt;t_len);
      |                                   ~~~~~^
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/access/htup.h:25:16: note: forward declaration of &#x27;struct MinimalTupleData&#x27;
   25 | typedef struct MinimalTupleData MinimalTupleData;
      |                ^
9 warnings and 4 errors generated.
make: *** [&lt;builtin&gt;: src/rumsort.o] Error 1</pre>

postgresql19Packages.tds_fdw
<pre>build flags: SHELL=/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wmissing-format-attribute -Wimplicit-fallthrough -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wstrict-prototypes -Wold-style-definition -fPIC -fvisibility=hidden -I./include/ -fvisibility=hidden  -I. -I./ -I/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server -I/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/internal -D_GNU_SOURCE  -I/nix/store/y20xzn5n8gaa6ax0ndk4d7wnm0h2wb4b-libxml2-2.15.4-dev/include/libxml2 -I/nix/store/rvqr4bmi5n8h3qp9rg3gb3m8ng4zmmz9-lz4-1.10.0-dev/include -I/nix/store/34mc2s7mv2gp2zahqi25ssqj2ajcyakb-zstd-1.5.7-dev/include -I/nix/store/shcyzn15cszh8p782ji8vcmn0d26qs99-icu4c-78.3-dev/include -I/nix/store/shl296qdmivhy3zsaxil2mk1ql06nn63-numactl-2.0.18-dev/include -I/nix/store/xl46abc5rw956pz2c2vp7nc4msm3gf50-liburing-2.14-dev/include  -c -o src/tds_fdw.o src/tds_fdw.c
src/tds_fdw.c:187:22: error: incompatible function pointer types passing &#x27;void (int)&#x27; to parameter of type &#x27;pqsigfunc&#x27; (aka &#x27;void (*)(int, const struct pg_signal_info *)&#x27;) [-Wincompatible-function-pointer-types]
  187 |     pqsignal(SIGINT, tds_signal_handler);
      |                      ^~~~~~~~~~~~~~~~~~
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/port.h:554:43: note: passing argument to parameter &#x27;func&#x27; here
  554 | extern void pqsignal(int signo, pqsigfunc func);
      |                                           ^
src/tds_fdw.c:3994:8: warning: unused variable &#x27;is_sql_server&#x27; [-Wunused-variable]
 3994 |         bool            is_sql_server = true;
      |                         ^~~~~~~~~~~~~
src/tds_fdw.c:3995:17: warning: unused variable &#x27;buf&#x27; [-Wunused-variable]
 3995 |         StringInfoData buf;
      |                        ^~~
src/tds_fdw.c:4190:23: warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
 4190 | void tds_clear_signals()
      |                       ^
      |                        void
3 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/tds_fdw.o] Error 1</pre>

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
6 warnings and 13 errors generated.
make: *** [&lt;builtin&gt;: versioning.o] Error 1</pre>

postgresql19Packages.repmgr
<pre>      |                               ^
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/executor/tuptable.h:144:3: note: previous definition is here
  144 | } TupleTableSlot;
      |   ^
In file included from repmgr.c:43:
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/pgstat.h:25:34: warning: redefinition of typedef &#x27;FullTransactionId&#x27; is a C11 feature [-Wtypedef-redefinition]
   25 | typedef struct FullTransactionId FullTransactionId;
      |                                  ^
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/access/transam.h:68:3: note: previous definition is here
   68 | } FullTransactionId;
      |   ^
In file included from repmgr.c:43:
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/pgstat.h:28:30: warning: redefinition of typedef &#x27;Relation&#x27; is a C11 feature [-Wtypedef-redefinition]
   28 | typedef struct RelationData *Relation;
      |                              ^
/nix/store/kkczzlkifdlrpl6sr1i2vzgqv9v40ps1-postgresql-19.0-dev/include/server/utils/relcache.h:27:30: note: previous definition is here
   27 | typedef struct RelationData *Relation;
      |                              ^
11 warnings and 12 errors generated.
make: *** [&lt;builtin&gt;: repmgr.o] Error 1</pre>

---
WARNING: Some logs were not included in this report: there were too many.
