From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql_19: 19beta4 -> 19rc1
Date: Sun, 25 Oct 2026 06:26:15 +0000
Message-ID: <578639.c6394370351@nixpkgs.nixlore.dev>
In-Reply-To: <578639@nixpkgs.nixlore.dev>
References: <578639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578639#issuecomment-6394370351
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 922f5432d702aaf638433eb01864813578c2eef8 → 0866bb19277bc0509d6a27e45bb6e77e32715b14

Expand this for a reproducible command.
```sh
npb --base 922f5432d702aaf638433eb01864813578c2eef8 --head b69cec550feb5b12dbe1a130bd8bfafbf19c9196 --patch b69cec550feb5b12dbe1a130bd8bfafbf19c9196...0866bb19277bc0509d6a27e45bb6e77e32715b14 --allow-broken --allow-unsupported -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 27 packages
- `postgresql19Packages.apache_datasketches`
- `postgresql19Packages.lantern`
- `postgresql19Packages.omnigres`
- `postgresql19Packages.pg_auto_failover`
- `postgresql19Packages.pg_bigm`
- `postgresql19Packages.pg_duckdb`
- `postgresql19Packages.pg_ed25519`
- `postgresql19Packages.pg_graphql`
- `postgresql19Packages.pg_search`
- `postgresql19Packages.pg_similarity`
- `postgresql19Packages.pg_textsearch`
- `postgresql19Packages.pg_when`
- `postgresql19Packages.pgactive`
- `postgresql19Packages.pglite_fusion`
- `postgresql19Packages.pgvectorscale`
- `postgresql19Packages.pgx_ulid`
- `postgresql19Packages.pointcloud`
- `postgresql19Packages.repmgr`
- `postgresql19Packages.rum`
- `postgresql19Packages.smlar`
- `postgresql19Packages.sqlite_fdw`
- `postgresql19Packages.tds_fdw`
- `postgresql19Packages.temporal_tables`
- `postgresql19Packages.timescaledb-apache`
- `postgresql19Packages.timescaledb_toolkit`
- `postgresql19Packages.timescaledb`
- `postgresql19Packages.vectorchord`

🚫 → 🚫 · 15 packages (14 unique)
- `postgresql19Packages.apache_datasketches.tests.extension`
- `postgresql19Packages.lantern.tests.extension`
- `postgresql19Packages.omnigres.tests.extension`
- `postgresql19Packages.pg_duckdb.tests.extension`
- `postgresql19Packages.pg_textsearch.tests.extension`
- `postgresql19Packages.pg_when.tests.extension`
- `postgresql19Packages.pgactive.tests.extension`
- `postgresql19Packages.pglite_fusion.tests.extension`
- `postgresql19Packages.pgvectorscale.tests.extension`
- `postgresql19Packages.pointcloud.tests.extension`
- `postgresql19Packages.rum.tests.extension`
- `postgresql19Packages.timescaledb-apache.tests.extension`
- `postgresql19Packages.timescaledb.tests.extension` = `postgresql19Packages.timescaledb_toolkit.tests.extension`
- `postgresql19Packages.vectorchord.tests.extension`

✅ → ✅ · 88 packages (80 unique)
- `postgresql19Packages.age.tests`
- `postgresql19Packages.age`
- `postgresql19Packages.anonymizer.tests`
- `postgresql19Packages.anonymizer`
- `postgresql19Packages.h3-pg.tests.extension`
- `postgresql19Packages.h3-pg`
- `postgresql19Packages.hypopg`
- `postgresql19Packages.ip4r.tests.extension`
- `postgresql19Packages.ip4r`
- `postgresql19Packages.jsonb_deep_sum`
- `postgresql19Packages.ogr_fdw`
- `postgresql19Packages.periods`
- `postgresql19Packages.pg-gvm`
- `postgresql19Packages.pg-semver.tests.extension`
- `postgresql19Packages.pg-semver`
- `postgresql19Packages.pg_background`
- `postgresql19Packages.pg_byteamagic.tests.extension`
- `postgresql19Packages.pg_byteamagic`
- `postgresql19Packages.pg_cron`
- `postgresql19Packages.pg_csv`
- `postgresql19Packages.pg_hint_plan`
- `postgresql19Packages.pg_hll`
- `postgresql19Packages.pg_ivm`
- `postgresql19Packages.pg_libversion`
- `postgresql19Packages.pg_net`
- `postgresql19Packages.pg_partman`
- `postgresql19Packages.pg_rational`
- `postgresql19Packages.pg_relusage`
- `postgresql19Packages.pg_repack.tests.extension`
- `postgresql19Packages.pg_repack.tests.version`
- `postgresql19Packages.pg_repack`
- `postgresql19Packages.pg_roaringbitmap`
- `postgresql19Packages.pg_safeupdate`
- `postgresql19Packages.pg_squeeze.tests.extension`
- `postgresql19Packages.pg_squeeze`
- `postgresql19Packages.pg_tle`
- `postgresql19Packages.pg_topn`
- `postgresql19Packages.pg_uuidv7`
- `postgresql19Packages.pgddl.tests.extension`
- `postgresql19Packages.pgddl`
- `postgresql19Packages.pgjwt.tests.extension`
- `postgresql19Packages.pgjwt.tests.pgjwt`
- `postgresql19Packages.pgjwt`
- `postgresql19Packages.pgmq`
- `postgresql19Packages.pgroonga.tests.regression`
- `postgresql19Packages.pgroonga`
- `postgresql19Packages.pgrouting`
- `postgresql19Packages.pgsodium.tests.extension`
- `postgresql19Packages.pgsodium`
- `postgresql19Packages.pgsql-http`
- `postgresql19Packages.pgtap.tests.extension`
- `postgresql19Packages.pgtap`
- `postgresql19Packages.pgvector`
- `postgresql19Packages.plperl.tests.extension`
- `postgresql19Packages.plperl`
- `postgresql19Packages.plpgsql_check.tests.extension`
- `postgresql19Packages.plpgsql_check`
- `postgresql19Packages.plpython3.tests.extension`
- `postgresql19Packages.plpython3`
- `postgresql19Packages.plr.tests.extension`
- `postgresql19Packages.plr`
- `postgresql19Packages.pltcl.tests.extension`
- `postgresql19Packages.pltcl`
- `postgresql19Packages.postgis.tests.extension`
- `postgresql19Packages.postgis`
- `postgresql19Packages.system_stats`
- `postgresql19Packages.tsja.tests.extension`
- `postgresql19Packages.tsja`
- `postgresql19Packages.wal2json.tests`
- `postgresql19Packages.wal2json`
- `postgresql_19.tests.pkg-config` = `postgresql_19_jit.tests.pkg-config`
- `postgresql_19.tests.postgresql-jit` = `postgresql_19_jit.tests.postgresql-jit`
- `postgresql_19.tests.postgresql-replication` = `postgresql_19_jit.tests.postgresql-replication`
- `postgresql_19.tests.postgresql-tls-client-cert` = `postgresql_19_jit.tests.postgresql-tls-client-cert`
- `postgresql_19.tests.postgresql-wal-receiver` = `postgresql_19_jit.tests.postgresql-wal-receiver`
- `postgresql_19.tests.postgresql.postgresql-backup-all` = `postgresql_19_jit.tests.postgresql.postgresql-backup-all`
- `postgresql_19.tests.postgresql.postgresql-clauses` = `postgresql_19_jit.tests.postgresql.postgresql-clauses`
- `postgresql_19.tests.postgresql.postgresql` = `postgresql_19_jit.tests.postgresql.postgresql`
- `postgresql_19_jit`
- `postgresql_19`
