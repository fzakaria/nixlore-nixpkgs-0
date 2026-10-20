From: "TheLubab" <TheLubab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocksdb: refactor and update to 11.8.1
Date: Tue, 20 Oct 2026 04:45:40 +0000
Message-ID: <576026.c6283591209@nixpkgs.nixlore.dev>
In-Reply-To: <576026@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026#issuecomment-6283591209
X-GitHub-Login: TheLubab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576026`
Commit: `ddd996a6a50cc55ec05e79424d070c4ae46ba9c0`

---
### `x86_64-linux`

  ⏩ 3 packages present in ofBorg's evaluation, but not found in the checkout:

- rocksdb_6_23
- rocksdb_7_10
- rocksdb_8_11

  ❌ 6 packages failed to build:

- python313Packages.sourmash
- python314Packages.sourmash
- ceph (libceph, ceph-client)
- sambaFull (samba4Full)
- ceph-csi
- qemu_full

  ✅ 30 packages built:

- autotier
- blockbook
- chickenPackages_5.chickenEggs.rocksdb
- electrs
- fulcrum
- haskellPackages.haskoin-node
- haskellPackages.haskoin-store
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- kvrocks
- blockstream-electrs
- matrix-conduit
- matrix-continuwuity
- matrix-tuwunel
- polkadot
- prometheus-kvrocks-exporter
- rocksdb
- rocksdb_10_10
- rocksdb_9_10
- rocksdb_8_3
- stalwart-enterprise
- stalwart_0_15
- stalwart_0_16
- surrealdb
- zenoh-backend-filesystem
- zenoh-backend-rocksdb
- sortmerna
- solana-agave
- solana-cli

---

Error logs: `x86_64-linux`

python313Packages.sourmash
<pre>    |                       ^^^ help: if this is intentional, prefix it with an underscore: `_idx`
    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: `sourmash` (lib) generated 1 warning (run `cargo fix --lib -p sourmash` to apply 1 suggestion)
    Finished `release` profile [optimized] target(s) in 13m 10s
warning: the following packages contain code that will be rejected by a future version of Rust: proc-macro-error2 v2.0.1
note: to see what the problems were, use the option `--future-incompat-report`, or run `cargo report future-incompatibilities --id 1`
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Including files matching &quot;include/sourmash.h&quot;
📦 Including files matching &quot;CITATION.cff&quot;
💼 Using the existing header at /build/sourmash-4.9.4/target/header.h
📦 Built wheel to /build/sourmash-4.9.4/dist/sourmash-4.9.4-py3-none-linux_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 13 minutes 24 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sourmash-4.9.4-py3-none-linux_x86_64.whl
  - cachetools&lt;7,&gt;=4 not satisfied by version 7.1.7</pre>

python314Packages.sourmash
<pre>    |                       ^^^ help: if this is intentional, prefix it with an underscore: `_idx`
    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: `sourmash` (lib) generated 1 warning (run `cargo fix --lib -p sourmash` to apply 1 suggestion)
    Finished `release` profile [optimized] target(s) in 9m 58s
warning: the following packages contain code that will be rejected by a future version of Rust: proc-macro-error2 v2.0.1
note: to see what the problems were, use the option `--future-incompat-report`, or run `cargo report future-incompatibilities --id 1`
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Including files matching &quot;include/sourmash.h&quot;
📦 Including files matching &quot;CITATION.cff&quot;
💼 Using the existing header at /build/sourmash-4.9.4/target/header.h
📦 Built wheel to /build/sourmash-4.9.4/dist/sourmash-4.9.4-py3-none-linux_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 10 minutes 14 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sourmash-4.9.4-py3-none-linux_x86_64.whl
  - cachetools&lt;7,&gt;=4 not satisfied by version 7.1.7</pre>

ceph
<pre>[  3%] Built target fmt
[  3%] Building CXX object src/common/options/CMakeFiles/common-options-objs.dir/immutable-object-cache_options.cc.o
[  3%] Building CXX object src/common/options/CMakeFiles/common-options-objs.dir/ceph-exporter_options.cc.o
-- isal_ext configure command succeeded.  See also /build/ceph-20.2.4.tar.gz-patched/build/src/erasure-code/isa/isal_ext-prefix/src/isal_ext-stamp/isal_ext-configure-*.log
[  3%] Performing build step for &#x27;isal_ext&#x27;
[  3%] Built target common_buffer_obj
[  3%] Building CXX object src/common/options/CMakeFiles/common-options-objs.dir/rgw_options.cc.o
[  3%] Built target jerasure_objs
[  3%] Linking CXX static library ../../lib/liberasure_code.a
[  3%] Built target erasure_code
[  3%] Linking CXX static library ../../lib/libextblkdev.a
[  3%] Built target extblkdev
-- isal_ext build command succeeded.  See also /build/ceph-20.2.4.tar.gz-patched/build/src/erasure-code/isa/isal_ext-prefix/src/isal_ext-stamp/isal_ext-build-*.log
[  3%] Performing install step for &#x27;isal_ext&#x27;
[  3%] Built target erasure_code_objs
-- isal_ext install command succeeded.  See also /build/ceph-20.2.4.tar.gz-patched/build/src/erasure-code/isa/isal_ext-prefix/src/isal_ext-stamp/isal_ext-install-*.log
[  3%] Completed &#x27;isal_ext&#x27;
[  3%] Built target isal_ext
[  5%] Built target common-options-objs
make: *** [Makefile:146: all] Error 2</pre>
