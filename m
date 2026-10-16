From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: fix forced system libraries
Date: Fri, 16 Oct 2026 06:51:59 +0000
Message-ID: <574648.c6209863661@nixpkgs.nixlore.dev>
In-Reply-To: <574648@nixpkgs.nixlore.dev>
References: <574648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574648#issuecomment-6209863661
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574648`
Commit: `012fd5bebfbeaced7d3ffaa072a0ec99d2fd8f13`

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- postgresql19Packages.pg_graphql
- postgresql19Packages.pg_search
- postgresql19Packages.pg_when
- postgresql19Packages.pglite_fusion
- postgresql19Packages.pgx_ulid

  :white_check_mark: 50 packages built:

- cargo-pgrx
- cargo-pgrx_0_16_0
- cargo-pgrx_0_16_1
- cargo-pgrx_0_17_0
- cargo-pgrx_0_18_0
- cargo-pgrx_0_19_0
- postgresql14Packages.anonymizer
- postgresql14Packages.pg_graphql
- postgresql14Packages.pg_when
- postgresql14Packages.pglite_fusion
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql14Packages.vectorchord
- postgresql15Packages.anonymizer
- postgresql15Packages.pg_graphql
- postgresql15Packages.pg_search
- postgresql15Packages.pg_when
- postgresql15Packages.pglite_fusion
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql15Packages.timescaledb_toolkit
- postgresql15Packages.vectorchord
- postgresql16Packages.anonymizer
- postgresql16Packages.pg_graphql
- postgresql16Packages.pg_search
- postgresql16Packages.pg_when
- postgresql16Packages.pglite_fusion
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresql16Packages.timescaledb_toolkit
- postgresql16Packages.vectorchord
- postgresql17Packages.anonymizer
- postgresql17Packages.pg_graphql
- postgresql17Packages.pg_search
- postgresql17Packages.pg_when
- postgresql17Packages.pglite_fusion
- postgresql17Packages.pgvectorscale
- postgresql17Packages.pgx_ulid
- postgresql17Packages.timescaledb_toolkit
- postgresql17Packages.vectorchord
- postgresqlPackages.anonymizer (postgresql18Packages.anonymizer)
- postgresqlPackages.pg_graphql (postgresql18Packages.pg_graphql)
- postgresqlPackages.pg_search (postgresql18Packages.pg_search)
- postgresqlPackages.pg_when (postgresql18Packages.pg_when)
- postgresqlPackages.pglite_fusion (postgresql18Packages.pglite_fusion)
- postgresqlPackages.pgvectorscale (postgresql18Packages.pgvectorscale)
- postgresqlPackages.pgx_ulid (postgresql18Packages.pgx_ulid)
- postgresqlPackages.timescaledb_toolkit (postgresql18Packages.timescaledb_toolkit)
- postgresqlPackages.vectorchord (postgresql18Packages.vectorchord)
- postgresql19Packages.anonymizer

---

Error logs: `aarch64-linux`

postgresql19Packages.pg_graphql
<pre>2026-10-16 06:44:44.842 GMT [105] LOG:  database system is ready to accept connections
 done
server started
2026-10-16 06:44:44.928 GMT [115] ERROR:  role &quot;nixbld&quot; already exists
2026-10-16 06:44:44.928 GMT [115] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2026-10-16 06:44:44.931 GMT [105] LOG:  received fast shutdown request
2026-10-16 06:44:44.931 GMT [105] LOG:  aborting any active transactions
2026-10-16 06:44:44.933 GMT [105] LOG:  background worker &quot;logical replication launcher&quot; (PID 113) exited with exit code 1
2026-10-16 06:44:44.933 GMT [108] LOG:  shutting down
2026-10-16 06:44:44.933 GMT [108] LOG:  checkpoint starting: shutdown fast
2026-10-16 06:44:44.935 GMT [108] LOG:  checkpoint complete: shutdown fast: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.001 s, total=0.002 s; sync files=2, longest=0.001 s, average=0.001 s; distance=0 kB, estimate=0 kB; lsn=0/0174ECC8, redo lsn=0/0174ECC8
2026-10-16 06:44:44.946 GMT [105] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg19&quot;) and `pg_config` from /nix/store/ygyi8qfbla6dbidhq2kmsfvmj3605avs-pg_config/bin/pg_config
    Building extension with features  pg19
     Running command &quot;/nix/store/4xg2np6a2m3ff0camgca44rb5h8g71nl-cargo-1.98.1/bin/cargo&quot; &quot;rustc&quot; &quot;--lib&quot; &quot;--manifest-path&quot; &quot;/build/source/Cargo.toml&quot; &quot;--release&quot; &quot;--features&quot; &quot; pg19&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;20&quot; &quot;--&quot; &quot;-C&quot; &quot;link-arg=-Wl,--no-gc-sections&quot;
error: the package &#x27;pg_graphql&#x27; does not contain this feature: pg19
help: there are similarly named features: pg14, pg15, pg16, pg17, pg18</pre>

postgresql19Packages.pg_search
<pre>2026-10-16 06:44:46.762 GMT [109] LOG:  database system is ready to accept connections
 done
server started
2026-10-16 06:44:46.850 GMT [119] ERROR:  role &quot;nixbld&quot; already exists
2026-10-16 06:44:46.850 GMT [119] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2026-10-16 06:44:46.854 GMT [109] LOG:  received fast shutdown request
2026-10-16 06:44:46.854 GMT [109] LOG:  aborting any active transactions
2026-10-16 06:44:46.857 GMT [109] LOG:  background worker &quot;logical replication launcher&quot; (PID 117) exited with exit code 1
2026-10-16 06:44:46.857 GMT [112] LOG:  shutting down
2026-10-16 06:44:46.857 GMT [112] LOG:  checkpoint starting: shutdown fast
2026-10-16 06:44:46.858 GMT [112] LOG:  checkpoint complete: shutdown fast: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.001 s, total=0.002 s; sync files=2, longest=0.001 s, average=0.001 s; distance=0 kB, estimate=0 kB; lsn=0/0174ECC8, redo lsn=0/0174ECC8
2026-10-16 06:44:46.869 GMT [109] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg19&quot;) and `pg_config` from /nix/store/ygyi8qfbla6dbidhq2kmsfvmj3605avs-pg_config/bin/pg_config
    Building extension with features  deferred_wal pg19
     Running command &quot;/nix/store/4xg2np6a2m3ff0camgca44rb5h8g71nl-cargo-1.98.1/bin/cargo&quot; &quot;rustc&quot; &quot;--lib&quot; &quot;--package&quot; &quot;pg_search&quot; &quot;--release&quot; &quot;--features&quot; &quot; deferred_wal pg19&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;20&quot; &quot;--&quot; &quot;-C&quot; &quot;link-arg=-Wl,--no-gc-sections&quot;
error: the package &#x27;pg_search&#x27; does not contain this feature: pg19
help: there are similarly named features: pg15, pg16, pg17, pg18</pre>

postgresql19Packages.pg_when
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pg_when-0.1.10-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pglite_fusion
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pglite_fusion-0.0.7-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pgx_ulid
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pgx_ulid-0.2.3-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>
