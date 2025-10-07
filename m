From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_graphql: init at 1.5.12-unstable-2025-09-01
Date: Tue, 07 Oct 2025 11:30:19 +0000
Message-ID: <449134.c3376475588@nixpkgs.nixlore.dev>
In-Reply-To: <449134@nixpkgs.nixlore.dev>
References: <449134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449134#issuecomment-3376475588
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449134`
Commit: `c79075468f62906a448a3662d485d636ffe86398`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- postgresql13Packages.pg_graphql
- postgresql18Packages.pg_graphql

  :white_check_mark: 4 packages built:

- postgresql14Packages.pg_graphql
- postgresql15Packages.pg_graphql
- postgresql16Packages.pg_graphql
- postgresqlPackages.pg_graphql (postgresql17Packages.pg_graphql)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- postgresql13Packages.pg_graphql
- postgresql18Packages.pg_graphql

  :white_check_mark: 4 packages built:

- postgresql14Packages.pg_graphql
- postgresql15Packages.pg_graphql
- postgresql16Packages.pg_graphql
- postgresqlPackages.pg_graphql (postgresql17Packages.pg_graphql)

---

Error logs: `x86_64-linux`

postgresql13Packages.pg_graphql
<pre>2025-10-07 11:14:49.415 GMT [75] LOG:  listening on Unix socket &quot;/build/tmp.AhWVghheMR/.s.PGSQL.5432&quot;
2025-10-07 11:14:49.422 GMT [76] LOG:  database system was shut down at 2025-10-07 11:14:47 GMT
2025-10-07 11:14:49.427 GMT [75] LOG:  database system is ready to accept connections
 done
server started
2025-10-07 11:14:49.505 GMT [84] ERROR:  role &quot;nixbld&quot; already exists
2025-10-07 11:14:49.505 GMT [84] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2025-10-07 11:14:49.506 GMT [75] LOG:  received fast shutdown request
2025-10-07 11:14:49.507 GMT [75] LOG:  aborting any active transactions
2025-10-07 11:14:49.508 GMT [75] LOG:  background worker &quot;logical replication launcher&quot; (PID 82) exited with exit code 1
2025-10-07 11:14:49.508 GMT [77] LOG:  shutting down
2025-10-07 11:14:49.522 GMT [75] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg13&quot;) and `pg_config` from /nix/store/fmf2ddwm51xl978p3hjffgmjnxiwqbgk-pg_config/bin/pg_config
    Building extension with features  pg13
     Running command &quot;/nix/store/6y9xrpc99bc74xzfpvni73cq7s19inly-cargo-1.89.0/bin/cargo&quot; &quot;build&quot; &quot;--lib&quot; &quot;--release&quot; &quot;--features&quot; &quot; pg13&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;32&quot;
error: the package &#x27;pg_graphql&#x27; does not contain this feature: pg13
help: there are similarly named features: pg14, pg15, pg16, pg17</pre>

postgresql18Packages.pg_graphql
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pg_graphql-1.5.12-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg18&#x27; found

  tip: a similar argument exists: &#x27;--pg17&#x27;

Usage: cargo pgrx init &lt;--pg12 &lt;PG12&gt;|--pg13 &lt;PG13&gt;|--pg14 &lt;PG14&gt;|--pg15 &lt;PG15&gt;|--pg16 &lt;PG16&gt;|--pg17 &lt;PG17&gt;|--base-port &lt;BASE_PORT&gt;|--base-testing-port &lt;BASE_TESTING_PORT&gt;|--configure-flag &lt;CONFIGURE_FLAG&gt;|--valgrind|--jobs &lt;JOBS&gt;&gt;

For more information, try &#x27;--help&#x27;.</pre>

---

Error logs: `aarch64-linux`

postgresql13Packages.pg_graphql
<pre>2025-10-07 11:15:41.247 GMT [73] LOG:  listening on Unix socket &quot;/build/tmp.5pPuEYh9pG/.s.PGSQL.5432&quot;
2025-10-07 11:15:41.249 GMT [74] LOG:  database system was shut down at 2025-10-07 11:15:41 GMT
2025-10-07 11:15:41.253 GMT [73] LOG:  database system is ready to accept connections
 done
server started
2025-10-07 11:15:41.350 GMT [82] ERROR:  role &quot;nixbld&quot; already exists
2025-10-07 11:15:41.350 GMT [82] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2025-10-07 11:15:41.352 GMT [73] LOG:  received fast shutdown request
2025-10-07 11:15:41.353 GMT [73] LOG:  aborting any active transactions
2025-10-07 11:15:41.356 GMT [73] LOG:  background worker &quot;logical replication launcher&quot; (PID 80) exited with exit code 1
2025-10-07 11:15:41.357 GMT [75] LOG:  shutting down
2025-10-07 11:15:41.364 GMT [73] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg13&quot;) and `pg_config` from /nix/store/shj9hp9y2v8qbii70mb4xyvmgh2gg8kc-pg_config/bin/pg_config
    Building extension with features  pg13
     Running command &quot;/nix/store/0zqjgmp2crk04dzw5sd4gvfnix90w90z-cargo-1.89.0/bin/cargo&quot; &quot;build&quot; &quot;--lib&quot; &quot;--release&quot; &quot;--features&quot; &quot; pg13&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;20&quot;
error: the package &#x27;pg_graphql&#x27; does not contain this feature: pg13
help: there are similarly named features: pg14, pg15, pg16, pg17</pre>

postgresql18Packages.pg_graphql
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pg_graphql-1.5.12-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg18&#x27; found

  tip: a similar argument exists: &#x27;--pg17&#x27;

Usage: cargo pgrx init &lt;--pg12 &lt;PG12&gt;|--pg13 &lt;PG13&gt;|--pg14 &lt;PG14&gt;|--pg15 &lt;PG15&gt;|--pg16 &lt;PG16&gt;|--pg17 &lt;PG17&gt;|--base-port &lt;BASE_PORT&gt;|--base-testing-port &lt;BASE_TESTING_PORT&gt;|--configure-flag &lt;CONFIGURE_FLAG&gt;|--valgrind|--jobs &lt;JOBS&gt;&gt;

For more information, try &#x27;--help&#x27;.</pre>
