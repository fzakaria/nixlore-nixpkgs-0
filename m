From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nostr-rs-relay
Date: Tue, 10 Nov 2026 06:06:28 +0000
Message-ID: <585937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585937
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Attempt a rebuild which included nostr-relay-rs (unstable), observe build failure.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352625773

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/cg5hiylzik8p2p4y29adrm0xwc74pzvv-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/nostr-rs-relay-0.10.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
[1m[92m   Compiling[0m proc-macro2 v1.0.105
[1m[92m   Compiling[0m quote v1.0.43
[1m[92m   Compiling[0m unicode-ident v1.0.22
[1m[92m   Compiling[0m libc v0.2.180
[1m[92m   Compiling[0m cfg-if v1.0.4
[1m[92m   Compiling[0m shlex v1.3.0
[1m[92m   Compiling[0m find-msvc-tools v0.1.7
[1m[92m   Compiling[0m autocfg v1.5.0
[1m[92m   Compiling[0m cc v1.2.52
[1m[92m   Compiling[0m version_check v0.9.5
[1m[92m   Compiling[0m pin-project-lite v0.2.16
[1m[92m   Compiling[0m smallvec v1.15.1
[1m[92m   Compiling[0m memchr v2.7.6
[1m[92m   Compiling[0m once_cell v1.21.3
[1m[92m   Compiling[0m syn v2.0.114
[1m[92m   Compiling[0m getrandom v0.2.17
[1m[92m   Compiling[0m zerocopy v0.8.33
[1m[92m   Compiling[0m typenum v1.19.0
[1m[92m   Compiling[0m generic-array v0.14.7
[1m[92m   Compiling[0m futures-core v0.3.31
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m lock_api v0.4.14
[1m[92m   Compiling[0m parking_lot_core v0.9.12
[1m[92m   Compiling[0m serde_core v1.0.228
[1m[92m   Compiling[0m bytes v1.11.0
[1m[92m   Compiling[0m parking_lot v0.12.5
[1m[92m   Compiling[0m futures-io v0.3.31
[1m[92m   Compiling[0m serde v1.0.228
[1m[92m   Compiling[0m ring v0.17.14
[1m[92m   Compiling[0m slab v0.4.11
[1m[92m   Compiling[0m errno v0.3.14
[1m[92m   Compiling[0m itoa v1.0.17
[1m[92m   Compiling[0m synstructure v0.13.2
[1m[92m   Compiling[0m signal-hook-registry v1.4.8
[1m[92m   Compiling[0m socket2 v0.6.1
[1m[92m   Compiling[0m mio v1.1.1
[1m[92m   Compiling[0m value-bag v1.12.0
[1m[92m   Compiling[0m crossbeam-utils v0.8.21
[1m[92m   Compiling[0m futures-sink v0.3.31
[1m[92m   Compiling[0m log v0.4.29
[1m[92m   Compiling[0m ppv-lite86 v0.2.21
[1m[92m   Compiling[0m zerofrom-derive v0.1.6
[1m[92m   Compiling[0m yoke-derive v0.8.1
[1m[92m   Compiling[0m zerovec-derive v0.11.2
[1m[92m   Compiling[0m serde_derive v1.0.228
[1m[92m   Compiling[0m displaydoc v0.2.5
[1m[92m   Compiling[0m tokio-macros v2.6.0
[1m[92m   Compiling[0m rand_core v0.6.4
[1m[92m   Compiling[0m tokio v1.49.0
[1m[92m   Compiling[0m pin-utils v0.1.0
[1m[92m   Compiling[0m rand_chacha v0.3.1
[1m[92m   Compiling[0m futures-macro v0.3.31
[1m[92m   Compiling[0m futures-channel v0.3.31
[1m[92m   Compiling[0m futures-task v0.3.31
[1m[92m   Compiling[0m icu_normalizer_data v2.1.1
[1m[92m   Compiling[0m icu_properties_data v2.1.2
[1m[92m   Compiling[0m futures-util v0.3.31
[1m[92m   Compiling[0m rand v0.8.5
[1m[92m   Compiling[0m zerofrom v0.1.6
[1m[92m   Compiling[0m syn v1.0.109
[1m[92m   Compiling[0m either v1.15.0
[1m[92m   Compiling[0m anyhow v1.0.100
[1m[92m   Compiling[0m stable_deref_trait v1.2.1
[1m[92m   Compiling[0m yoke v0.8.1
[1m[92m   Compiling[0m ring v0.16.20
[1m[92m   Compiling[0m equivalent v1.0.2
[1m[92m   Compiling[0m hashbrown v0.16.1
[1m[92m   Compiling[0m indexmap v2.13.0
[1m[92m   Compiling[0m zerovec v0.11.5
[1m[92m   Compiling[0m crypto-common v0.1.7
[1m[92m   Compiling[0m tracing-core v0.1.36
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m tracing-attributes v0.1.31
[1m[92m   Compiling[0m ahash v0.8.12
[1m[92m   Compiling[0m indexmap v1.9.3
[1m[92m   Compiling[0m zmij v1.0.14
[1m[92m   Compiling[0m bitflags v1.3.2
[1m[92m   Compiling[0m tracing v0.1.44
[1m[92m   Compiling[0m http v0.2.12
[1m[92m   Compiling[0m itertools v0.10.5
[1m[92m   Compiling[0m untrusted v0.9.0
[1m[92m   Compiling[0m prost-derive v0.11.9
[1m[92m   Compiling[0m tinystr v0.8.2
[1m[92m   Compiling[0m ahash v0.7.8
[1m[92m   Compiling[0m rustls v0.20.9
[1m[92m   Compiling[0m percent-encoding v2.3.2
[1m[92m   Compiling[0m parking_lot_core v0.8.6
[1m[92m   Compiling[0m thiserror v1.0.69
[1m[92m   Compiling[0m writeable v0.6.2
[1m[92m   Compiling[0m litemap v0.8.1
[1m[92m   Compiling[0m httparse v1.10.1
[1m[92m   Compiling[0m rustversion v1.0.22
[1m[92m   Compiling[0m icu_locale_core v2.1.1
[1m[92m   Compiling[0m potential_utf v0.1.4
[1m[92m   Compiling[0m tokio-util v0.7.18
[1m[92m   Compiling[0m zerotrie v0.2.3
[1m[92m   Compiling[0m block-buffer v0.10.4
[1m[92m   Compiling[0m subtle v2.6.1
[1m[92m   Compiling[0m icu_provider v2.1.1
[1m[92m   Compiling[0m digest v0.10.7
[1m[92m   Compiling[0m icu_collections v2.1.1
[1m[92m   Compiling[0m concurrent-queue v2.5.0
[1m[92m   Compiling[0m thiserror-impl v1.0.69
[1m[92m   Compiling[0m autocfg v0.1.8
[1m[92m   Compiling[0m getrandom v0.3.4
[1m[92m   Compiling[0m parking v2.2.1
[1m[92m   Compiling[0m tower-service v0.3.3
[1m[92m   Compiling[0m rand_core v0.4.2
[1m[92m   Compiling[0m base64 v0.21.7
[1m[92m   Compiling[0m http-body v0.4.6
[1m[92m   Compiling[0m hashbrown v0.12.3
[1m[92m   Compiling[0m try-lock v0.2.5
[1m[92m   Compiling[0m cpufeatures v0.2.17
[1m[92m   Compiling[0m want v0.3.1
[1m[92m   Compiling[0m icu_properties v2.1.2
[1m[92m   Compiling[0m icu_normalizer v2.1.1
[1m[92m   Compiling[0m sct v0.7.1
[1m[92m   Compiling[0m h2 v0.3.27
[1m[92m   Compiling[0m pin-project-internal v1.1.10
[1m[92m   Compiling[0m aho-corasick v1.1.4
[1m[92m   Compiling[0m socket2 v0.5.10
[1m[92m   Compiling[0m regex-syntax v0.8.8
[1m[92m   Compiling[0m httpdate v1.0.3
[1m[92m   Compiling[0m serde_json v1.0.149
[1m[92m   Compiling[0m bitflags v2.10.0
[1m[92m   Compiling[0m hyper v0.14.32
[1m[92m   Compiling[0m regex-automata v0.4.13
[1m[92m   Compiling[0m pin-project v1.1.10
[1m[92m   Compiling[0m idna_adapter v1.2.1
[1m[92m   Compiling[0m webpki v0.22.4
[1m[92m   Compiling[0m axum-core v0.3.4
[1m[92m   Compiling[0m async-trait v0.1.89
[1m[92m   Compiling[0m lazy_static v1.5.0
[1m[92m   Compiling[0m tower-layer v0.3.3
[1m[92m   Compiling[0m utf8_iter v1.0.4
[1m[92m   Compiling[0m spin v0.5.2
[1m[92m   Compiling[0m minimal-lexical v0.2.1
[1m[92m   Compiling[0m fastrand v2.3.0
[1m[92m   Compiling[0m base64 v0.13.1
[1m[92m   Compiling[0m unicode-segmentation v1.12.0
[1m[92m   Compiling[0m rustix v1.1.3
[1m[92m   Compiling[0m untrusted v0.7.1
[1m[92m   Compiling[0m rustix v0.38.44
[1m[92m   Compiling[0m heck v0.4.1
[1m[92m   Compiling[0m nom v7.1.3
[1m[92m   Compiling[0m idna v1.1.0
[1m[92m   Compiling[0m rand_core v0.3.1
[1m[92m   Compiling[0m event-listener v5.4.1
[1m[92m   Compiling[0m axum v0.6.20
[1m[92m   Compiling[0m form_urlencoded v1.2.2
[1m[92m   Compiling[0m tokio-stream v0.1.18
[1m[92m   Compiling[0m instant v0.1.13
[1m[92m   Compiling[0m tinyvec_macros v0.1.1
[1m[92m   Compiling[0m prettyplease v0.1.25
[1m[92m   Compiling[0m linux-raw-sys v0.4.15
[1m[92m   Compiling[0m mime v0.3.17
[1m[92m   Compiling[0m allocator-api2 v0.2.21
[1m[92m   Compiling[0m byteorder v1.5.0
[1m[92m   Compiling[0m bitcoin-private v0.1.0
[1m[92m   Compiling[0m ucd-trie v0.1.7
[1m[92m   Compiling[0m paste v1.0.15
[1m[92m   Compiling[0m linux-raw-sys v0.11.0
[1m[92m   Compiling[0m pest v2.8.5
[1m[92m   Compiling[0m hashbrown v0.14.5
[1m[92m   Compiling[0m tinyvec v1.10.0
[1m[92m   Compiling[0m url v2.5.8
[1m[92m   Compiling[0m event-listener-strategy v0.5.4
[1m[92m   Compiling[0m futures-lite v2.6.1
[1m[92m   Compiling[0m tower v0.4.13
[1m[92m   Compiling[0m prost v0.11.9
[1m[92m   Compiling[0m num-integer v0.1.46
[1m[92m   Compiling[0m tokio-io-timeout v1.2.1
[1m[92m   Compiling[0m block-padding v0.3.3
[1m[92m   Compiling[0m secp256k1-sys v0.8.2
[1m[92m   Compiling[0m secp256k1-sys v0.6.1
[1m[92m   Compiling[0m num-bigint v0.2.6
[1m[92m   Compiling[0m home v0.5.12
[1m[92m   Compiling[0m fixedbitset v0.4.2
[1m[92m   Compiling[0m matchit v0.7.3
[1m[92m   Compiling[0m vcpkg v0.2.15
[1m[92m   Compiling[0m sync_wrapper v0.1.2
[1m[92m   Compiling[0m crc32fast v1.5.0
[1m[92m   Compiling[0m pkg-config v0.3.32
[1m[92m   Compiling[0m libsqlite3-sys v0.23.2
[1m[92m   Compiling[0m petgraph v0.6.5
[1m[92m   Compiling[0m tempfile v3.24.0
[1m[92m   Compiling[0m which v4.4.2
[1m[92m   Compiling[0m inout v0.1.4
[1m[92m   Compiling[0m hyper-timeout v0.4.1
[1m[92m   Compiling[0m prost-types v0.11.9
[1m[92m   Compiling[0m tokio-rustls v0.23.4
[1m[92m   Compiling[0m unicode-normalization v0.1.25
[1m[92m   Compiling[0m parking_lot v0.11.2
[1m[92m   Compiling[0m pest_meta v2.8.5
[1m[92m   Compiling[0m regex v1.12.2
[1m[92m   Compiling[0m hmac v0.12.1
[1m[92m   Compiling[0m rustls-pemfile v1.0.4
[1m[92m   Compiling[0m rand_pcg v0.1.2
[1m[92m   Compiling[0m rand_chacha v0.1.1
[1m[92m   Compiling[0m dirs-sys v0.3.7
[1m[92m   Compiling[0m num-rational v0.2.4
[1m[92m   Compiling[0m num-complex v0.2.4
[1m[92m   Compiling[0m async-io v2.6.0
[1m[92m   Compiling[0m ahash v0.4.8
[1m[92m   Compiling[0m event-listener v2.5.3
[1m[92m   Compiling[0m adler2 v2.0.1
[1m[92m   Compiling[0m multimap v0.8.3
[1m[92m   Compiling[0m unicode-bidi v0.3.18
[1m[92m   Compiling[0m rustls v0.21.12
[1m[92m   Compiling[0m atomic-waker v1.1.2
[1m[92m   Compiling[0m crc-catalog v2.4.0
[1m[92m   Compiling[0m iana-time-zone v0.1.64
[1m[92m   Compiling[0m hex_lit v0.1.1
[1m[92m   Compiling[0m simd-adler32 v0.3.8
[1m[92m   Compiling[0m unicode_categories v0.1.1
[1m[92m   Compiling[0m unicode-properties v0.1.4
[1m[92m   Compiling[0m async-task v4.7.1
[1m[92m   Compiling[0m bech32 v0.9.1
[1m[92m   Compiling[0m utf8parse v0.2.2
[1m[92m   Compiling[0m anstyle-parse v0.2.7
[1m[92m   Compiling[0m stringprep v0.1.5
[1m[92m   Compiling[0m prost-build v0.11.9
[1m[92m   Compiling[0m miniz_oxide v0.8.9
[1m[92m   Compiling[0m sqlformat v0.2.6
[1m[92m   Compiling[0m chrono v0.4.43
[1m[92m   Compiling[0m crc v3.4.0
[1m[92m   Compiling[0m piper v0.2.4
[1m[92m   Compiling[0m hashbrown v0.9.1
[1m[92m   Compiling[0m dirs v4.0.0
[1m[92m   Compiling[0m hkdf v0.12.4
[1m[92m   Compiling[0m pest_generator v2.8.5
[1m[92m   Compiling[0m bitcoin_hashes v0.12.0
[1m[92m   Compiling[0m crossbeam-queue v0.3.12
[1m[92m   Compiling[0m futures-intrusive v0.4.2
[1m[92m   Compiling[0m sqlx-rt v0.6.3
[1m[92m   Compiling[0m cipher v0.4.4
[1m[92m   Compiling[0m polling v3.11.0
[1m[92m   Compiling[0m hashlink v0.8.4
[1m[92m   Compiling[0m sha1 v0.10.6
[1m[92m   Compiling[0m sha2 v0.10.9
[1m[92m   Compiling[0m atoi v1.0.0
[1m[92m   Compiling[0m async-channel v2.5.0
[1m[92m   Compiling[0m hashbrown v0.11.2
[1m[92m   Compiling[0m sharded-slab v0.1.7
[1m[92m   Compiling[0m matchers v0.2.0
[1m[92m   Compiling[0m webpki-roots v0.22.6
[1m[92m   Compiling[0m md-5 v0.10.6
[1m[92m   Compiling[0m rand v0.6.5
[1m[92m   Compiling[0m rustls-webpki v0.101.7
[1m[92m   Compiling[0m tracing-log v0.2.0
[1m[92m   Compiling[0m futures-executor v0.3.31
[1m[92m   Compiling[0m dlv-list v0.2.3
[1m[92m   Compiling[0m bitcoin_hashes v0.11.0
[1m[92m   Compiling[0m tikv-jemalloc-sys v0.5.4+5.3.0-patched
[1m[92m   Compiling[0m secp256k1-sys v0.4.2
[1m[92m   Compiling[0m thread_local v1.1.9
[1m[92m   Compiling[0m powerfmt v0.2.0
[1m[92m   Compiling[0m anstyle-query v1.1.5
[1m[92m   Compiling[0m thiserror v2.0.17
[1m[92m   Compiling[0m is_terminal_polyfill v1.70.2
[1m[92m   Compiling[0m protobuf v2.28.0
[1m[92m   Compiling[0m nu-ansi-term v0.50.3
[1m[92m   Compiling[0m hex v0.4.3
[1m[92m   Compiling[0m whoami v1.6.1
[1m[92m   Compiling[0m dotenvy v0.15.7
[1m[92m   Compiling[0m portable-atomic v1.13.0
[1m[92m   Compiling[0m colorchoice v1.0.4
[1m[92m   Compiling[0m bitcoin v0.30.2
[1m[92m   Compiling[0m anstyle v1.0.13
[1m[92m   Compiling[0m anstream v0.6.21
[1m[92m   Compiling[0m sqlx-core v0.6.3
[1m[92m   Compiling[0m tracing-subscriber v0.3.22
[1m[92m   Compiling[0m deranged v0.5.5
[1m[92m   Compiling[0m secp256k1 v0.24.3
[1m[91merror[0m: failed to run custom build command for `tikv-jemalloc-sys v0.5.4+5.3.0-patched`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/tikv-jemalloc-sys-b3cbab5e5c299842/build-script-build` (exit status: 101)
  --- stdout
  TARGET=x86_64-unknown-linux-gnu
  HOST=x86_64-unknown-linux-gnu
  NUM_JOBS=4
  OUT_DIR="/build/source/target/x86_64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-79990f3efeefb59f/out"
  BUILD_DIR="/build/source/target/x86_64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-79990f3efeefb59f/out/build"
  SRC_DIR="/build/nostr-rs-relay-0.10.0-vendor/source-registry-0/tikv-jemalloc-sys-0.5.4+5.3.0-patched"
  cargo:rustc-cfg=prefixed
  cargo:rerun-if-env-changed=JEMALLOC_OVERRIDE
  jemalloc override set

  --- stderr

  thread 'main' (6231) panicked at /build/nostr-rs-relay-0.10.0-vendor/source-registry-0/tikv-jemalloc-sys-0.5.4+5.3.0-patched/build.rs:106:9:
  Path to `jemalloc` in `JEMALLOC_OVERRIDE=nixpkgs.ytlO/use/system/library/lib/libjemalloc` does not exist
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
[1m[33mwarning[0m: build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05.20261105.c56a87d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/qyccs9pc22b3fvl2lxia3jagcg97dn48-source`

### Notify maintainers

@jurraca 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585937
