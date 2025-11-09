From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Sun, 09 Nov 2025 20:08:48 +0000
Message-ID: <460095.r3440328508@nixpkgs.nixlore.dev>
In-Reply-To: <460095@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#pullrequestreview-3440328508
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message needs to change similar to the PR title.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460095`
Commit: `ee6af099ac10682359f0a12b56e41d96e62e55d0`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- postgresql14Packages.pg_search
- postgresql15Packages.pg_search
- postgresql16Packages.pg_search
- postgresqlPackages.pg_search (postgresql17Packages.pg_search)
- postgresql18Packages.pg_search

  :white_check_mark: 1 package built:

- cargo-pgrx_0_15_0

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- postgresql14Packages.pg_search
- postgresql15Packages.pg_search
- postgresql16Packages.pg_search
- postgresqlPackages.pg_search (postgresql17Packages.pg_search)
- postgresql18Packages.pg_search

  :white_check_mark: 1 package built:

- cargo-pgrx_0_15_0

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- cargo-pgrx_0_15_0

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- cargo-pgrx_0_15_0

---

Error logs: `x86_64-linux`

postgresql14Packages.pg_search
<pre>  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ko-dic-d8a3ac0076a35bfd/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ko-dic-7002eb3548fd1e38/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;
error: failed to run custom build command for `lindera-cc-cedict v0.43.3`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-cc-cedict-3f9f80f2f0f82911/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-cc-cedict-d9568a7a279c9f50/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;</pre>

postgresql15Packages.pg_search
<pre>  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-cc-cedict-3f9f80f2f0f82911/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-cc-cedict-d9568a7a279c9f50/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;
error: failed to run custom build command for `lindera-ko-dic v0.43.3`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ko-dic-d8a3ac0076a35bfd/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ko-dic-7002eb3548fd1e38/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;</pre>

postgresql16Packages.pg_search
<pre>  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ipadic-ee68adb886a55f20/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ipadic-448c176cdc3d42a2/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;
error: failed to run custom build command for `lindera-ko-dic v0.43.3`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ko-dic-d8a3ac0076a35bfd/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ko-dic-7002eb3548fd1e38/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;</pre>

postgresqlPackages.pg_search
<pre>  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ipadic-ee68adb886a55f20/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ipadic-448c176cdc3d42a2/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;
error: failed to run custom build command for `lindera-cc-cedict v0.43.3`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-cc-cedict-3f9f80f2f0f82911/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-cc-cedict-d9568a7a279c9f50/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;</pre>

postgresql18Packages.pg_search
<pre>2025-11-09 19:54:38.278 GMT [74] LOG:  database system is ready to accept connections
 done
server started
2025-11-09 19:54:38.353 GMT [85] ERROR:  role &quot;nixbld&quot; already exists
2025-11-09 19:54:38.353 GMT [85] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2025-11-09 19:54:38.355 GMT [74] LOG:  received fast shutdown request
2025-11-09 19:54:38.357 GMT [74] LOG:  aborting any active transactions
2025-11-09 19:54:38.359 GMT [74] LOG:  background worker &quot;logical replication launcher&quot; (PID 83) exited with exit code 1
2025-11-09 19:54:38.359 GMT [78] LOG:  shutting down
2025-11-09 19:54:38.361 GMT [78] LOG:  checkpoint starting: shutdown immediate
2025-11-09 19:54:38.379 GMT [78] LOG:  checkpoint complete: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.009 s, total=0.021 s; sync files=2, longest=0.007 s, average=0.005 s; distance=0 kB, estimate=0 kB; lsn=0/175F220, redo lsn=0/175F220
2025-11-09 19:54:38.390 GMT [74] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg18&quot;) and `pg_config` from /nix/store/aba3jd8pwlkapi05ylcavgcimfkmdaph-pg_config/bin/pg_config
    Building extension with features  pg18
     Running command &quot;/nix/store/ynhfvh8h1da3l2hnm15ab2fh3h8a6lf4-cargo-1.89.0/bin/cargo&quot; &quot;build&quot; &quot;--lib&quot; &quot;--package&quot; &quot;pg_search&quot; &quot;--release&quot; &quot;--features&quot; &quot; pg18&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;32&quot;
error: the package &#x27;pg_search&#x27; does not contain this feature: pg18
help: there are similarly named features: pg14, pg15, pg16, pg17</pre>

---

Error logs: `aarch64-linux`

postgresql14Packages.pg_search
<pre>  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ko-dic-312d1ebb87a603f7/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ko-dic-149b0721c6d385ea/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;
error: failed to run custom build command for `lindera-cc-cedict v0.43.3`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-cc-cedict-b48551891e965df5/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-cc-cedict-2f00f317a13215b8/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;</pre>

postgresql15Packages.pg_search
<pre>  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-cc-cedict-b48551891e965df5/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-cc-cedict-2f00f317a13215b8/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;
error: failed to run custom build command for `lindera-ko-dic v0.43.3`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ko-dic-312d1ebb87a603f7/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ko-dic-149b0721c6d385ea/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;</pre>

postgresql16Packages.pg_search
<pre>  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ipadic-f47876d51c32b7a7/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ipadic-6c1b56c7e59b8d0d/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;
error: failed to run custom build command for `lindera-ko-dic v0.43.3`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ko-dic-312d1ebb87a603f7/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ko-dic-149b0721c6d385ea/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;</pre>

postgresqlPackages.pg_search
<pre>  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-ipadic-f47876d51c32b7a7/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-ipadic-6c1b56c7e59b8d0d/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;
error: failed to run custom build command for `lindera-cc-cedict v0.43.3`
note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/lindera-cc-cedict-b48551891e965df5/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml
  cargo::rustc-env=LINDERA_WORKDIR=/build/source/target/release/build/lindera-cc-cedict-2f00f317a13215b8/out

  --- stderr
  Error: &quot;Failed to download a valid file from all sources&quot;</pre>

postgresql18Packages.pg_search
<pre>2025-11-09 19:56:49.463 GMT [72] LOG:  database system is ready to accept connections
 done
server started
2025-11-09 19:56:49.553 GMT [83] ERROR:  role &quot;nixbld&quot; already exists
2025-11-09 19:56:49.553 GMT [83] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2025-11-09 19:56:49.555 GMT [72] LOG:  received fast shutdown request
2025-11-09 19:56:49.555 GMT [72] LOG:  aborting any active transactions
2025-11-09 19:56:49.557 GMT [72] LOG:  background worker &quot;logical replication launcher&quot; (PID 81) exited with exit code 1
2025-11-09 19:56:49.557 GMT [76] LOG:  shutting down
2025-11-09 19:56:49.558 GMT [76] LOG:  checkpoint starting: shutdown immediate
2025-11-09 19:56:49.559 GMT [76] LOG:  checkpoint complete: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.001 s, total=0.002 s; sync files=2, longest=0.001 s, average=0.001 s; distance=0 kB, estimate=0 kB; lsn=0/175F228, redo lsn=0/175F228
2025-11-09 19:56:49.569 GMT [72] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg18&quot;) and `pg_config` from /nix/store/wkm0jyr5pvy3qzn641bqkp4d67ir16rz-pg_config/bin/pg_config
    Building extension with features  pg18
     Running command &quot;/nix/store/cp19l4m09lp45cm86ilvqpl1n1bwf5fz-cargo-1.89.0/bin/cargo&quot; &quot;build&quot; &quot;--lib&quot; &quot;--package&quot; &quot;pg_search&quot; &quot;--release&quot; &quot;--features&quot; &quot; pg18&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;20&quot;
error: the package &#x27;pg_search&#x27; does not contain this feature: pg18
help: there are similarly named features: pg14, pg15, pg16, pg17</pre>

Seems like this doesn't work, yet.

PG 18 is not supported, yet - the others have a different error.
