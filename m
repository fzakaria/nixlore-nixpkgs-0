From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocksdb_10_10: init at 10.10.1
Date: Wed, 01 Jul 2026 18:15:37 +0000
Message-ID: <537105.c4858829665@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105#issuecomment-4858829665
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4 packages failed to build out of 36. 3 likely due to flaky upstream tests. 1 due to `substituteStream()` warning (?).

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537105`
Commit: `64416d78c5a85a6dfb934b1fed84bad2e4c50dc1`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- matrix-tuwunel
- rocksdb_9_10
- stalwart-enterprise
- stalwart_0_15

  :white_check_mark: 32 packages built:

- blockbook
- autotier
- blockstream-electrs
- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- chickenPackages_5.chickenEggs.rocksdb
- electrs
- haskellPackages.haskoin-node
- fulcrum
- haskellPackages.rocksdb-haskell
- haskellPackages.haskoin-store
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- kvrocks
- matrix-conduit
- matrix-continuwuity
- polkadot
- prometheus-kvrocks-exporter
- python313Packages.sourmash
- python314Packages.sourmash
- rocksdb
- qemu_full
- rocksdb_10_10
- rocksdb_8_3
- sambaFull (samba4Full)
- solana-agave
- solana-cli
- sortmerna
- stalwart_0_16
- surrealdb
- zenoh-backend-filesystem
- zenoh-backend-rocksdb

---

Error logs: `x86_64-linux`

matrix-tuwunel
<pre>---- listener_init_err stdout ----
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Summary ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Snapshot file: src/main/tests/snapshots/listener_init_err__listener_init_err@listener_init_err.snap
Snapshot: listener_init_err@listener_init_err
Source: src/main/tests/listener_init_err.rs:30
────────────────────────────────────────────────────────────────────────────────

thread &#x27;listener_init_err&#x27; (26904) panicked at /build/matrix-tuwunel-1.7.1-vendor/source-registry-0/insta-1.47.2/src/utils.rs:91:48:
called `Result::unwrap()` on an `Err` value: Os { code: 32, kind: BrokenPipe, message: &quot;Broken pipe&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
note: panic did not contain expected string
      panic message: &quot;called `Result::unwrap()` on an `Err` value: Os { code: 32, kind: BrokenPipe, message: \&quot;Broken pipe\&quot; }&quot;
 expected substring: &quot;&#x27;unix_socket_path&#x27; directive in your configuration&quot;

failures:
    listener_init_err

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 43.88s

error: test failed, to rerun pass `-p tuwunel --test listener_init_err`</pre>

rocksdb_9_10
<pre>-- Installing: /nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0/lib/cmake/rocksdb/RocksDBTargets.cmake
-- Installing: /nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0/lib/cmake/rocksdb/RocksDBTargets-release.cmake
-- Installing: /nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0/lib/cmake/rocksdb/RocksDBConfig.cmake
-- Installing: /nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0/lib/cmake/rocksdb/RocksDBConfigVersion.cmake
-- Installing: /nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0/lib/pkgconfig/rocksdb.pc
Running phase: fixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;fixupPhase&quot;}
Patching &#x27;/nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0/lib/pkgconfig/rocksdb.pc&#x27; includedir to output /nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0
shrinking RPATHs of ELF executables and libraries in /nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0
shrinking /nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0/lib/librocksdb.so.9.10.0
checking for references to /build/ in /nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0...
patching script interpreter paths in /nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0
stripping (with command strip and flags -S -p) in  /nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/axiws4j0f1wdx7hzvv1p3ji3a6a38fgr-rocksdb-9.10.0-tools
shrinking /nix/store/axiws4j0f1wdx7hzvv1p3ji3a6a38fgr-rocksdb-9.10.0-tools/bin/ldb
shrinking /nix/store/axiws4j0f1wdx7hzvv1p3ji3a6a38fgr-rocksdb-9.10.0-tools/bin/sst_dump
checking for references to /build/ in /nix/store/axiws4j0f1wdx7hzvv1p3ji3a6a38fgr-rocksdb-9.10.0-tools...
patching script interpreter paths in /nix/store/axiws4j0f1wdx7hzvv1p3ji3a6a38fgr-rocksdb-9.10.0-tools
stripping (with command strip and flags -S -p) in  /nix/store/axiws4j0f1wdx7hzvv1p3ji3a6a38fgr-rocksdb-9.10.0-tools/bin
substituteStream() in derivation rocksdb-9.10.0: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;/nix/store/k672ybhgm4h5symn1barw6jc3vrlcg72-rocksdb-9.10.0/lib/pkgconfig/rocksdb.pc&#x27;)</pre>

stalwart-enterprise
<pre>test smtp::queue::manager::queue_due ... ok
test smtp::outbound::ip_lookup::ip_lookup_strategy ... ok
test smtp::outbound::mta_sts::mta_sts_verify ... ok
test smtp::outbound::dane::dane_verify ... ok

failures:

---- smtp::management::report::manage_reports stdout ----

thread &#x27;smtp::management::report::manage_reports&#x27; (18324) panicked at tests/src/smtp/management/report.rs:127:10:
called `Result::unwrap()` on an `Err` value: &quot;error sending request for url (https://127.0.0.1:9980/api/queue/reports)&quot;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    smtp::management::report::manage_reports

test result: FAILED. 37 passed; 1 failed; 5 ignored; 0 measured; 29 filtered out; finished in 8.77s

error: test failed, to rerun pass `-p tests --lib`</pre>

stalwart_0_15
<pre>test smtp::outbound::mta_sts::mta_sts_verify ... ok
test smtp::outbound::fallback_relay::fallback_relay ... ok
test smtp::outbound::ip_lookup::ip_lookup_strategy ... ok
test smtp::outbound::tls::starttls_optional ... ok

failures:

---- smtp::outbound::dane::dane_verify stdout ----

thread &#x27;smtp::outbound::dane::dane_verify&#x27; (38445) panicked at tests/src/smtp/inbound/mod.rs:47:23:
No queue event received.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    smtp::outbound::dane::dane_verify

test result: FAILED. 37 passed; 1 failed; 5 ignored; 0 measured; 29 filtered out; finished in 7.88s

error: test failed, to rerun pass `-p tests --lib`</pre>
