From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pg_jsonschema: init at 0.3.4
Date: Mon, 30 Nov 2026 13:40:34 +0000
Message-ID: <595493.c7280191086@nixpkgs.nixlore.dev>
In-Reply-To: <595493@nixpkgs.nixlore.dev>
References: <595493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595493#issuecomment-7280191086
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · a69c1c233abc2e0c0bbf0193cd128fe738ef3b6d → d0706c1e8b637648875a6c7f5abc1add608b3c4e
```sh
npb -s x86_64-linux --base a69c1c233abc2e0c0bbf0193cd128fe738ef3b6d --head 6b70d204de0d00e673ecea4854453b7cffe8e0e4 --patch 6b70d204de0d00e673ecea4854453b7cffe8e0e4...d0706c1e8b637648875a6c7f5abc1add608b3c4e
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 3 packages
- `postgresql19Packages.pg_graphql`
- `postgresql19Packages.pg_search`
- `postgresql19Packages.pgx_ulid`

✅ → ✅ · 87 packages (70 unique)
- `postgresql15Packages.anonymizer.tests`
- `postgresql15Packages.anonymizer`
- `postgresql15Packages.pg_graphql`
- `postgresql15Packages.pg_search`
- `postgresql15Packages.pg_when.tests.extension`
- `postgresql15Packages.pg_when`
- `postgresql15Packages.pglite_fusion.tests.extension`
- `postgresql15Packages.pglite_fusion`
- `postgresql15Packages.pgvectorscale.tests.extension`
- `postgresql15Packages.pgvectorscale`
- `postgresql15Packages.pgx_ulid`
- `postgresql15Packages.vectorchord.tests.extension`
- `postgresql15Packages.vectorchord`
- `postgresql16Packages.anonymizer.tests`
- `postgresql16Packages.anonymizer`
- `postgresql16Packages.pg_graphql`
- `postgresql16Packages.pg_search`
- `postgresql16Packages.pg_when.tests.extension`
- `postgresql16Packages.pg_when`
- `postgresql16Packages.pglite_fusion.tests.extension`
- `postgresql16Packages.pglite_fusion`
- `postgresql16Packages.pgvectorscale.tests.extension`
- `postgresql16Packages.pgvectorscale`
- `postgresql16Packages.pgx_ulid`
- `postgresql16Packages.timescaledb_toolkit.tests.extension`
- `postgresql16Packages.timescaledb_toolkit`
- `postgresql16Packages.vectorchord.tests.extension`
- `postgresql16Packages.vectorchord`
- `postgresql17Packages.anonymizer.tests`
- `postgresql17Packages.anonymizer`
- `postgresql17Packages.lead.tests.extension`
- `postgresql17Packages.lead`
- `postgresql17Packages.pg_graphql`
- `postgresql17Packages.pg_search`
- `postgresql17Packages.pg_when.tests.extension`
- `postgresql17Packages.pg_when`
- `postgresql17Packages.pglite_fusion.tests.extension`
- `postgresql17Packages.pglite_fusion`
- `postgresql17Packages.pgvectorscale.tests.extension`
- `postgresql17Packages.pgvectorscale`
- `postgresql17Packages.pgx_ulid`
- `postgresql17Packages.timescaledb_toolkit.tests.extension`
- `postgresql17Packages.timescaledb_toolkit`
- `postgresql17Packages.vectorchord.tests.extension`
- `postgresql17Packages.vectorchord`
- `postgresql19Packages.anonymizer.tests`
- `postgresql19Packages.anonymizer`
- `postgresql19Packages.pg_when.tests.extension`
- `postgresql19Packages.pg_when`
- `postgresql19Packages.pglite_fusion.tests.extension`
- `postgresql19Packages.pglite_fusion`
- `postgresql19Packages.vectorchord.tests.extension`
- `postgresql19Packages.vectorchord`
- `postgresqlPackages.anonymizer.tests` = `postgresql18Packages.anonymizer.tests`
- `postgresqlPackages.anonymizer` = `postgresql18Packages.anonymizer`
- `postgresqlPackages.lead.tests.extension` = `postgresql18Packages.lead.tests.extension`
- `postgresqlPackages.lead` = `postgresql18Packages.lead`
- `postgresqlPackages.pg_graphql` = `postgresql18Packages.pg_graphql`
- `postgresqlPackages.pg_search` = `postgresql18Packages.pg_search`
- `postgresqlPackages.pg_when.tests.extension` = `postgresql18Packages.pg_when.tests.extension`
- `postgresqlPackages.pg_when` = `postgresql18Packages.pg_when`
- `postgresqlPackages.pglite_fusion.tests.extension` = `postgresql18Packages.pglite_fusion.tests.extension`
- `postgresqlPackages.pglite_fusion` = `postgresql18Packages.pglite_fusion`
- `postgresqlPackages.pgvectorscale.tests.extension` = `postgresql18Packages.pgvectorscale.tests.extension`
- `postgresqlPackages.pgvectorscale` = `postgresql18Packages.pgvectorscale`
- `postgresqlPackages.pgx_ulid` = `postgresql18Packages.pgx_ulid`
- `postgresqlPackages.timescaledb_toolkit.tests.extension` = `postgresql18Packages.timescaledb_toolkit.tests.extension`
- `postgresqlPackages.timescaledb_toolkit` = `postgresql18Packages.timescaledb_toolkit`
- `postgresqlPackages.vectorchord.tests.extension` = `postgresql18Packages.vectorchord.tests.extension`
- `postgresqlPackages.vectorchord` = `postgresql18Packages.vectorchord`

➖ → ✅ · 13 packages (11 unique)
- `cargo-pgrx_0_20_1`
- `postgresql15Packages.pg_jsonschema.tests.extension`
- `postgresql15Packages.pg_jsonschema`
- `postgresql16Packages.pg_jsonschema.tests.extension`
- `postgresql16Packages.pg_jsonschema`
- `postgresql17Packages.pg_jsonschema.tests.extension`
- `postgresql17Packages.pg_jsonschema`
- `postgresql19Packages.pg_jsonschema.tests.extension`
- `postgresql19Packages.pg_jsonschema`
- `postgresqlPackages.pg_jsonschema.tests.extension` = `postgresql18Packages.pg_jsonschema.tests.extension`
- `postgresqlPackages.pg_jsonschema` = `postgresql18Packages.pg_jsonschema`
