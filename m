From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: 0.17.0 -> 0.18.0
Date: Tue, 19 May 2026 10:04:41 +0000
Message-ID: <521862.c4486653560@nixpkgs.nixlore.dev>
In-Reply-To: <521862@nixpkgs.nixlore.dev>
References: <521862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521862#issuecomment-4486653560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521862`
Commit: `945fdab78bf5921752ff92dac6bcc87a4d5d95c1`

---
### `x86_64-linux`

  :x: 36 packages failed to build:

- cargo-pgrx_0_12_6
- cargo-pgrx_0_16_0
- cargo-pgrx_0_16_1
- cargo-pgrx_0_17_0
- postgresql14Packages.anonymizer
- postgresql14Packages.pg_graphql
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql14Packages.vectorchord
- postgresql15Packages.anonymizer
- postgresql15Packages.pg_graphql
- postgresql15Packages.pg_search
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql15Packages.timescaledb_toolkit
- postgresql15Packages.vectorchord
- postgresql16Packages.anonymizer
- postgresql16Packages.pg_graphql
- postgresql16Packages.pg_search
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresql16Packages.timescaledb_toolkit
- postgresql16Packages.vectorchord
- postgresqlPackages.anonymizer (postgresql17Packages.anonymizer)
- postgresqlPackages.pg_graphql (postgresql17Packages.pg_graphql)
- postgresqlPackages.pg_search (postgresql17Packages.pg_search)
- postgresqlPackages.pgvectorscale (postgresql17Packages.pgvectorscale)
- postgresqlPackages.pgx_ulid (postgresql17Packages.pgx_ulid)
- postgresqlPackages.timescaledb_toolkit (postgresql17Packages.timescaledb_toolkit)
- postgresqlPackages.vectorchord (postgresql17Packages.vectorchord)
- postgresql18Packages.anonymizer
- postgresql18Packages.pg_graphql
- postgresql18Packages.pg_search
- postgresql18Packages.pgvectorscale
- postgresql18Packages.pgx_ulid
- postgresql18Packages.vectorchord

  :white_check_mark: 1 package built:

- cargo-pgrx

---
### `aarch64-linux`

  :x: 36 packages failed to build:

- cargo-pgrx_0_12_6
- cargo-pgrx_0_16_0
- cargo-pgrx_0_16_1
- cargo-pgrx_0_17_0
- postgresql14Packages.anonymizer
- postgresql14Packages.pg_graphql
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql14Packages.vectorchord
- postgresql15Packages.anonymizer
- postgresql15Packages.pg_graphql
- postgresql15Packages.pg_search
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql15Packages.timescaledb_toolkit
- postgresql15Packages.vectorchord
- postgresql16Packages.anonymizer
- postgresql16Packages.pg_graphql
- postgresql16Packages.pg_search
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresql16Packages.timescaledb_toolkit
- postgresql16Packages.vectorchord
- postgresqlPackages.anonymizer (postgresql17Packages.anonymizer)
- postgresqlPackages.pg_graphql (postgresql17Packages.pg_graphql)
- postgresqlPackages.pg_search (postgresql17Packages.pg_search)
- postgresqlPackages.pgvectorscale (postgresql17Packages.pgvectorscale)
- postgresqlPackages.pgx_ulid (postgresql17Packages.pgx_ulid)
- postgresqlPackages.timescaledb_toolkit (postgresql17Packages.timescaledb_toolkit)
- postgresqlPackages.vectorchord (postgresql17Packages.vectorchord)
- postgresql18Packages.anonymizer
- postgresql18Packages.pg_graphql
- postgresql18Packages.pg_search
- postgresql18Packages.pgvectorscale
- postgresql18Packages.pgx_ulid
- postgresql18Packages.vectorchord

  :white_check_mark: 1 package built:

- cargo-pgrx

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- cargo-pgrx_0_12_6
- cargo-pgrx_0_16_0
- cargo-pgrx_0_16_1
- cargo-pgrx_0_17_0

  :white_check_mark: 1 package built:

- cargo-pgrx

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- cargo-pgrx_0_12_6
- cargo-pgrx_0_16_0
- cargo-pgrx_0_16_1
- cargo-pgrx_0_17_0

  :white_check_mark: 1 package built:

- cargo-pgrx

---

Error logs: `x86_64-linux`

cargo-pgrx_0_12_6
<pre>test command::schema::tests::test_parse_managed_postmasters ... FAILED

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (4785) panicked at src/command/schema.rs:624:40:
called `Result::unwrap()` on an `Err` value: /build/tmp.qkOQFDRdi1/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /build/cargo-pgrx-0.12.6-vendor/source-registry-0/pgrx-pg-config-0.12.6/src/lib.rs:536:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_16_0
<pre>test command::schema::tests::test_parse_universal_binary_slice ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (6756) panicked at src/command/schema.rs:663:40:
called `Result::unwrap()` on an `Err` value: /build/tmp.oYkzLQMvjo/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /build/cargo-pgrx-0.16.0-vendor/source-registry-0/pgrx-pg-config-0.16.0/src/lib.rs:584:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_16_1
<pre>test command::schema::tests::test_parse_universal_binary_slice ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (6294) panicked at src/command/schema.rs:663:40:
called `Result::unwrap()` on an `Err` value: /build/tmp.bapbL828fJ/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /build/cargo-pgrx-0.16.1-vendor/source-registry-0/pgrx-pg-config-0.16.1/src/lib.rs:584:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_17_0
<pre>test command::schema::tests::test_parse_managed_postmasters ... FAILED

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (6294) panicked at src/command/schema.rs:586:40:
called `Result::unwrap()` on an `Err` value: /build/tmp.TYZRd6KNBn/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /build/cargo-pgrx-0.17.0-vendor/source-registry-0/pgrx-pg-config-0.17.0/src/lib.rs:596:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

---

Error logs: `aarch64-linux`

cargo-pgrx_0_12_6
<pre>test command::schema::tests::test_parse_universal_binary_slice ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (4755) panicked at src/command/schema.rs:624:40:
called `Result::unwrap()` on an `Err` value: /build/tmp.lQXI6FOl0j/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /build/cargo-pgrx-0.12.6-vendor/source-registry-0/pgrx-pg-config-0.12.6/src/lib.rs:536:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_16_0
<pre>test command::schema::tests::test_slice_unknown_architecture ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (6713) panicked at src/command/schema.rs:663:40:
called `Result::unwrap()` on an `Err` value: /build/tmp.Pe8pvAc1uK/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /build/cargo-pgrx-0.16.0-vendor/source-registry-0/pgrx-pg-config-0.16.0/src/lib.rs:584:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_16_1
<pre>test command::schema::tests::test_slice_unknown_architecture ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (6237) panicked at src/command/schema.rs:663:40:
called `Result::unwrap()` on an `Err` value: /build/tmp.G87YXGtVlx/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /build/cargo-pgrx-0.16.1-vendor/source-registry-0/pgrx-pg-config-0.16.1/src/lib.rs:584:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_17_0
<pre>test command::schema::tests::test_parse_universal_binary_slice ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (6237) panicked at src/command/schema.rs:586:40:
called `Result::unwrap()` on an `Err` value: /build/tmp.M1POIQQGJU/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /build/cargo-pgrx-0.17.0-vendor/source-registry-0/pgrx-pg-config-0.17.0/src/lib.rs:596:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

---

Error logs: `x86_64-darwin`

cargo-pgrx_0_12_6
<pre>test command::schema::tests::test_parse_managed_postmasters ... FAILED

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (4726496) panicked at src/command/schema.rs:624:40:
called `Result::unwrap()` on an `Err` value: /nix/var/nix/builds/nix-42353-1356059365/tmp.XtNo7J8gMq/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /nix/var/nix/builds/nix-42353-1356059365/cargo-pgrx-0.12.6-vendor/source-registry-0/pgrx-pg-config-0.12.6/src/lib.rs:536:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_16_0
<pre>test command::schema::tests::test_slice_unknown_architecture ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (4727254) panicked at src/command/schema.rs:663:40:
called `Result::unwrap()` on an `Err` value: /nix/var/nix/builds/nix-42337-1504873394/tmp.1dTGGD1WOR/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /nix/var/nix/builds/nix-42337-1504873394/cargo-pgrx-0.16.0-vendor/source-registry-0/pgrx-pg-config-0.16.0/src/lib.rs:584:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_16_1
<pre>test command::schema::tests::test_slice_unknown_architecture ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (4725959) panicked at src/command/schema.rs:663:40:
called `Result::unwrap()` on an `Err` value: /nix/var/nix/builds/nix-42335-888258945/tmp.SMoZUvURwW/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /nix/var/nix/builds/nix-42335-888258945/cargo-pgrx-0.16.1-vendor/source-registry-0/pgrx-pg-config-0.16.1/src/lib.rs:584:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_17_0
<pre>test command::schema::tests::test_slice_unknown_architecture ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (4727352) panicked at src/command/schema.rs:586:40:
called `Result::unwrap()` on an `Err` value: /nix/var/nix/builds/nix-42352-1907905002/tmp.Leu7AabXgE/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /nix/var/nix/builds/nix-42352-1907905002/cargo-pgrx-0.17.0-vendor/source-registry-0/pgrx-pg-config-0.17.0/src/lib.rs:596:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

---

Error logs: `aarch64-darwin`

cargo-pgrx_0_12_6
<pre>test command::schema::tests::test_slice_unknown_architecture ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (4668429) panicked at src/command/schema.rs:624:40:
called `Result::unwrap()` on an `Err` value: /nix/var/nix/builds/nix-42306-1567137317/tmp.b4zTiLrG93/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /nix/var/nix/builds/nix-42306-1567137317/cargo-pgrx-0.12.6-vendor/source-registry-0/pgrx-pg-config-0.12.6/src/lib.rs:536:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_16_0
<pre>test command::schema::tests::test_slice_unknown_architecture ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (4671373) panicked at src/command/schema.rs:663:40:
called `Result::unwrap()` on an `Err` value: /nix/var/nix/builds/nix-42303-3118540219/tmp.AU2AOt7b6U/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /nix/var/nix/builds/nix-42303-3118540219/cargo-pgrx-0.16.0-vendor/source-registry-0/pgrx-pg-config-0.16.0/src/lib.rs:584:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_16_1
<pre>test command::schema::tests::test_slice_unknown_architecture ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (4685525) panicked at src/command/schema.rs:663:40:
called `Result::unwrap()` on an `Err` value: /nix/var/nix/builds/nix-42330-477261849/tmp.SRAR2IUBw6/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /nix/var/nix/builds/nix-42330-477261849/cargo-pgrx-0.16.1-vendor/source-registry-0/pgrx-pg-config-0.16.1/src/lib.rs:584:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>

cargo-pgrx_0_17_0
<pre>test command::schema::tests::test_slice_unknown_architecture ... ok

failures:

---- command::schema::tests::test_parse_managed_postmasters stdout ----

thread &#x27;command::schema::tests::test_parse_managed_postmasters&#x27; (4657660) panicked at src/command/schema.rs:586:40:
called `Result::unwrap()` on an `Err` value: /nix/var/nix/builds/nix-42300-659904820/tmp.bG3xpTBatq/config.toml not found.  Have you run `cargo pgrx init` yet?

Location:
    /nix/var/nix/builds/nix-42300-659904820/cargo-pgrx-0.17.0-vendor/source-registry-0/pgrx-pg-config-0.17.0/src/lib.rs:596:32
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    command::schema::tests::test_parse_managed_postmasters

test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--bin cargo-pgrx`</pre>
