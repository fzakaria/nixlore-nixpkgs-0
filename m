From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cargo-nextest
Date: Mon, 27 Oct 2025 08:00:13 +0000
Message-ID: <456113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456113
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build `cargo-nextest` in the current master.
This was introduced with d9b3891fe8d7351be3965f533ce2f2338de989ce

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/311281287

### Relevant log output

Long Log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qpgkv0yvyyq69a76hca0sc14xlf1bgzn-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-cargo-nextest-0.9.108.drv-0/source/Cargo.lock and /private/tmp/nix-build-cargo-nextest-0.9.108.drv-0/cargo-nextest-0.9.108-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 14 --target aarch64-apple-darwin --offline --profile release -p cargo-nextest
   Compiling proc-macro2 v1.0.101
   Compiling unicode-ident v1.0.20
   Compiling libc v0.2.177
   Compiling serde_core v1.0.228
   Compiling cfg-if v1.0.4
   Compiling memchr v2.7.5
   Compiling serde v1.0.228
   Compiling once_cell v1.21.3
   Compiling log v0.4.28
   Compiling pin-project-lite v0.2.16
   Compiling itoa v1.0.15
   Compiling serde_json v1.0.145
   Compiling bitflags v2.9.4
   Compiling futures-core v0.3.31
   Compiling zerocopy v0.8.27
   Compiling thiserror v2.0.17
   Compiling allocator-api2 v0.2.21
   Compiling equivalent v1.0.2
   Compiling rustix v1.0.7
   Compiling bytes v1.10.1
   Compiling getrandom v0.3.3
   Compiling futures-sink v0.3.31
   Compiling smallvec v1.15.1
   Compiling hashbrown v0.16.0
   Compiling shlex v1.3.0
   Compiling ucd-trie v0.1.7
   Compiling camino v1.2.1
   Compiling pest v2.8.3
   Compiling futures-channel v0.3.31
   Compiling tracing-core v0.1.34
   Compiling ryu v1.0.20
   Compiling unicode-width v0.2.0
   Compiling slab v0.4.11
   Compiling autocfg v1.5.0
   Compiling usdt-impl v0.6.0
   Compiling version_check v0.9.5
   Compiling futures-io v0.3.31
   Compiling pin-utils v0.1.0
   Compiling futures-task v0.3.31
   Compiling pest_meta v2.8.3
   Compiling adler2 v2.0.1
   Compiling fnv v1.0.7
   Compiling plain v0.2.3
   Compiling quote v1.0.40
   Compiling miniz_oxide v0.8.9
   Compiling jobserver v0.1.33
   Compiling object v0.36.7
   Compiling syn v2.0.106
   Compiling signal-hook-registry v1.4.5
   Compiling errno v0.3.12
   Compiling mio v1.0.4
   Compiling cc v1.2.30
   Compiling socket2 v0.6.0
   Compiling pretty-hex v0.4.1
   Compiling thread-id v5.0.0
   Compiling http v1.3.1
   Compiling owo-colors v4.2.3
   Compiling zeroize v1.8.1
   Compiling byteorder v1.5.0
   Compiling gimli v0.31.1
   Compiling target-lexicon v0.13.2
   Compiling guppy-workspace-hack v0.1.0
   Compiling indexmap v2.12.0
   Compiling rustc-demangle v0.1.25
   Compiling terminal_size v0.4.2
   Compiling ring v0.17.14
   Compiling http-body v1.0.1
   Compiling rustls-pki-types v1.12.0
   Compiling getrandom v0.2.16
   Compiling num-traits v0.2.19
   Compiling aho-corasick v1.1.3
   Compiling percent-encoding v2.3.2
   Compiling typenum v1.18.0
   Compiling signal-hook v0.3.18
   Compiling target-spec v3.5.4
   Compiling regex-syntax v0.8.8
   Compiling pulldown-cmark v0.13.0
   Compiling httparse v1.10.1
   Compiling addr2line v0.24.2
   Compiling idna_adapter v1.0.0
   Compiling untrusted v0.9.0
   Compiling winnow v0.7.13
   Compiling utf8parse v0.2.2
   Compiling pest_generator v2.8.3
   Compiling anstyle-parse v0.2.6
   Compiling cfg-expr v0.20.3
   Compiling generic-array v0.14.7
   Compiling either v1.15.0
   Compiling try-lock v0.2.5
   Compiling unicase v2.8.1
   Compiling is_ci v1.2.0
   Compiling pkg-config v0.3.32
   Compiling tower-service v0.3.3
   Compiling is_terminal_polyfill v1.70.1
   Compiling colorchoice v1.0.3
   Compiling anstyle v1.0.10
   Compiling rustls v0.23.27
   Compiling anstyle-query v1.1.2
   Compiling backtrace v0.3.75
   Compiling unicode-linebreak v0.1.5
   Compiling fastrand v2.3.0
   Compiling regex-automata v0.4.12
   Compiling atomic-waker v1.1.2
   Compiling zstd-sys v2.0.15+zstd.1.5.7
   Compiling tempfile v3.20.0
   Compiling textwrap v0.16.2
   Compiling anstream v0.6.18
   Compiling serde_derive v1.0.228
   Compiling thiserror-impl v2.0.17
   Compiling zerocopy-derive v0.8.27
   Compiling scroll_derive v0.13.1
   Compiling tokio-macros v2.6.0
   Compiling futures-macro v0.3.31
   Compiling pest_derive v2.8.3
   Compiling tracing-attributes v0.1.30
   Compiling backtrace-ext v0.2.1
   Compiling tokio v1.48.0
   Compiling scroll v0.13.0
   Compiling futures-util v0.3.31
   Compiling goblin v0.10.3
   Compiling dtrace-parser v0.3.0
   Compiling tracing v0.1.41
   Compiling miette-derive v7.6.0
   Compiling ppv-lite86 v0.2.21
   Compiling supports-color v3.0.2
   Compiling want v0.3.1
   Compiling semver v1.0.27
   Compiling rand_core v0.9.3
   Compiling dof v0.4.0
   Compiling include_dir_macros v0.7.4
   Compiling console v0.16.0
   Compiling supports-hyperlinks v3.1.0
   Compiling strsim v0.11.1
   Compiling tokio-util v0.7.15
   Compiling h2 v0.4.10
   Compiling portable-atomic v1.11.0
   Compiling clap_lex v0.7.4
   Compiling supports-unicode v3.0.0
   Compiling heck v0.5.0
   Compiling unicode-width v0.1.14
   Compiling subtle v2.6.1
   Compiling clap_derive v4.5.49
   Compiling clap_builder v4.5.50
   Compiling miette v7.6.0
   Compiling nextest-workspace-hack v0.1.0 (/private/tmp/nix-build-cargo-nextest-0.9.108.drv-0/source/workspace-hack)
   Compiling include_dir v0.7.4
   Compiling rand_chacha v0.9.0
   Compiling form_urlencoded v1.2.2
   Compiling socket2 v0.5.10
   Compiling ahash v0.8.12
   Compiling rustls-webpki v0.103.3
   Compiling lock_api v0.4.13
   Compiling hyper v1.6.0
   Compiling sync_wrapper v1.0.2
   Compiling unicode-segmentation v1.12.0
   Compiling utf8_iter v1.0.4
   Compiling base64 v0.22.1
   Compiling lazy_static v1.5.0
   Compiling foldhash v0.1.5
   Compiling ipnet v2.11.0
   Compiling parking_lot_core v0.9.11
   Compiling tower-layer v0.3.3
   Compiling bit-vec v0.8.0
   Compiling tower v0.5.2
   Compiling hyper-util v0.1.13
   Compiling bit-set v0.8.0
   Compiling hashbrown v0.15.5
   Compiling sharded-slab v0.1.7
   Compiling convert_case v0.7.1
   Compiling tokio-rustls v0.26.2
   Compiling idna v1.1.0
   Compiling clap v4.5.50
   Compiling target-spec-miette v0.4.5
   Compiling rand v0.9.2
   Compiling cargo-platform v0.3.0
   Compiling serde_tokenstream v0.2.2
   Compiling toml_parser v1.0.4
   Compiling webpki-roots v1.0.0
   Compiling pathdiff v0.2.3
   Compiling serde_spanned v1.0.3
   Compiling toml_datetime v0.7.3
   Compiling os_pipe v1.2.2
   Compiling tracing-log v0.2.0
   Compiling thread_local v1.1.8
   Compiling fixedbitset v0.5.7
   Compiling cfg_aliases v0.2.1
   Compiling thiserror v1.0.69
   Compiling iri-string v0.7.8
   Compiling debug-ignore v1.0.5
   Compiling core-foundation-sys v0.8.7
   Compiling scopeguard v1.2.0
   Compiling zstd-safe v7.2.4
   Compiling xxhash-rust v0.8.15
   Compiling rustix v0.38.44
   Compiling iana-time-zone v0.1.63
   Compiling petgraph v0.8.2
   Compiling nix v0.30.1
   Compiling tracing-subscriber v0.3.20
   Compiling sigchld v0.2.4
   Compiling hyper-rustls v0.27.6
   Compiling cargo_metadata v0.23.0
   Compiling url v2.5.7
   Compiling derive_more-impl v2.0.1
   Compiling tower-http v0.6.6
   Compiling serde_urlencoded v0.7.1
   Compiling block-buffer v0.10.4
   Compiling crypto-common v0.1.6
   Compiling futures-executor v0.3.31
   Compiling smol_str v0.3.2
   Compiling serde_spanned v0.6.9
   Compiling uuid v1.18.1
   Compiling toml_datetime v0.6.11
   Compiling regex v1.12.2
   Compiling thiserror-impl v1.0.69
   Compiling pin-project-internal v1.1.10
   Compiling itertools v0.14.0
   Compiling http-body-util v0.1.3
   Compiling xattr v1.5.0
   Compiling filetime v0.2.25
   Compiling console v0.15.11
   Compiling vte v0.14.1
   Compiling quick-xml v0.37.5
   Compiling bstr v1.12.0
   Compiling crc32fast v1.4.2
   Compiling mime v0.3.17
   Compiling eyre v0.6.12
   Compiling self_update v0.42.0
   Compiling tinyvec_macros v0.1.1
   Compiling number_prefix v0.4.0
   Compiling litrs v0.4.1
   Compiling static_assertions v1.1.0
   Compiling nested v0.1.1
   Compiling toml_write v0.1.2
   Compiling color-spantrace v0.3.0
   Compiling guppy v0.17.23
   Compiling toml_edit v0.22.27
   Compiling indicatif v0.17.11
   Compiling tinyvec v1.9.0
   Compiling reqwest v0.12.19
   Compiling document-features v0.2.11
   Compiling globset v0.4.17
   Compiling flate2 v1.1.1
   Compiling pin-project v1.1.10
   Compiling strip-ansi-escapes v0.2.1
   Compiling tar v0.4.44
   Compiling newtype-uuid v1.3.1
   Compiling nextest-metadata v0.12.2 (/private/tmp/nix-build-cargo-nextest-0.9.108.drv-0/source/nextest-metadata)
   Compiling futures v0.3.31
   Compiling derive_more v2.0.1
   Compiling digest v0.10.7
   Compiling tracing-error v0.2.1
   Compiling parking_lot v0.12.4
   Compiling shared_child v1.1.1
   Compiling chrono v0.4.42
   Compiling toml v0.9.8
   Compiling usdt-attr-macro v0.6.0
   Compiling usdt-macro v0.6.0
   Compiling signal-hook-mio v0.2.4
   Compiling self-replace v1.5.0
   Compiling memmap2 v0.9.8
   Compiling cpufeatures v0.2.17
   Compiling toml_writer v1.0.4
   Compiling shell-words v1.1.0
   Compiling recursion v0.5.4
   Compiling indenter v0.3.4
   Compiling foldhash v0.2.0
   Compiling urlencoding v2.1.3
   Compiling shared_thread v0.2.0
   Compiling unit-prefix v0.5.1
   Compiling humantime v2.3.0
   Compiling rustc-hash v2.1.1
   Compiling indicatif v0.18.0
   Compiling iddqd v0.3.14
   Compiling duct v1.1.0
   Compiling humantime-serde v1.1.1
   Compiling nextest-filtering v0.16.0 (/private/tmp/nix-build-cargo-nextest-0.9.108.drv-0/source/nextest-filtering)
   Compiling toml_edit v0.23.7
   Compiling sha2 v0.10.9
   Compiling usdt v0.6.0
   Compiling crossterm v0.29.0
   Compiling config v0.15.18
   Compiling quick-junit v0.5.1
   Compiling atomicwrites v0.4.4
   Compiling toml v0.8.23
   Compiling async-scoped v0.9.0
   Compiling mukti-metadata v0.3.0
   Compiling unicode-normalization v0.1.24
   Compiling future-queue v0.4.0
   Compiling tokio-stream v0.1.17
   Compiling camino-tempfile v1.4.1
   Compiling derive-where v1.6.0
   Compiling cargo-nextest v0.9.108 (/private/tmp/nix-build-cargo-nextest-0.9.108.drv-0/source/cargo-nextest)
   Compiling serde_ignored v0.1.14
   Compiling serde_path_to_error v0.1.20
   Compiling indent_write v2.2.0
   Compiling swrite v0.1.0
   Compiling hex v0.4.3
   Compiling home v0.5.11
   Compiling color-eyre v0.6.5
   Compiling dialoguer v0.12.0
   Compiling enable-ansi-support v0.3.1
   Compiling zstd v0.13.3
   Compiling nextest-runner v0.91.0 (/private/tmp/nix-build-cargo-nextest-0.9.108.drv-0/source/nextest-runner)
error: custom attribute panicked
  --> nextest-runner/src/usdt.rs:63:1
   |
63 | #[usdt::provider(provider = "nextest")]
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = help: message: called `Result::unwrap()` on an `Err` value: IO(Os { code: 2, kind: NotFound, message: "No such file or directory" })

error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
   --> nextest-runner/src/usdt.rs:205:23
    |
205 |           $crate::usdt::usdt_probes::run__done!(|| {
    |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
    |
   ::: nextest-runner/src/runner/imp.rs:381:9
    |
381 | /         crate::fire_usdt!(UsdtRunDone {
382 | |             run_id: self.run_id,
383 | |             profile_name: self.profile.name().to_owned(),
384 | |             total_tests: run_stats.initial_run_count,
...   |
389 | |             paused_nanos: _stopwatch_end.paused.as_nanos() as u64,
390 | |         });
    | |__________- in this macro invocation
    |
    = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
   --> nextest-runner/src/usdt.rs:198:23
    |
198 |           $crate::usdt::usdt_probes::run__start!(|| {
    |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
    |
   ::: nextest-runner/src/runner/imp.rs:327:9
    |
327 | /         crate::fire_usdt!(UsdtRunStart {
328 | |             run_id: self.run_id,
329 | |             profile_name: self.profile.name().to_owned(),
330 | |             total_tests: self.test_list.test_count(),
331 | |             filter_count: self.test_list.run_count(),
332 | |             test_threads: self.test_threads,
333 | |         });
    | |__________- in this macro invocation
    |
    = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
   --> nextest-runner/src/usdt.rs:142:23
    |
142 |           $crate::usdt::usdt_probes::test__attempt__done!(|| {
    |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
    |
   ::: nextest-runner/src/runner/executor.rs:935:9
    |
935 | /         crate::fire_usdt!(UsdtTestAttemptDone {
936 | |             attempt_id: test.test_instance.id().attempt_id(
937 | |                 self.run_id,
938 | |                 test.stress_index.map(|s| s.current),
...   |
952 | |             stress_total: test.stress_index.and_then(|s| s.total.map(|t| t.get())),
953 | |         });
    | |__________- in this macro invocation
    |
    = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
   --> nextest-runner/src/usdt.rs:132:23
    |
132 |           $crate::usdt::usdt_probes::test__attempt__start!(|| {
    |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
    |
   ::: nextest-runner/src/runner/executor.rs:730:9
    |
730 | /         crate::fire_usdt!(UsdtTestAttemptStart {
731 | |             attempt_id: test.test_instance.id().attempt_id(
732 | |                 self.run_id,
733 | |                 test.stress_index.map(|s| s.current),
...   |
745 | |             stress_total: test.stress_index.and_then(|s| s.total.map(|t| t.get())),
746 | |         });
    | |__________- in this macro invocation
    |
    = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
   --> nextest-runner/src/usdt.rs:170:23
    |
170 |           $crate::usdt::usdt_probes::setup__script__start!(|| {
    |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
    |
   ::: nextest-runner/src/runner/executor.rs:393:9
    |
393 | /         crate::fire_usdt!(UsdtSetupScriptStart {
394 | |             id: script
395 | |                 .script_id
396 | |                 .unique_id(self.run_id, script.stress_index.map(|s| s.current)),
...   |
403 | |             stress_total: script.stress_index.and_then(|s| s.total.map(|t| t.get())),
404 | |         });
    | |__________- in this macro invocation
    |
    = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
   --> nextest-runner/src/usdt.rs:160:23
    |
160 |           $crate::usdt::usdt_probes::test__attempt__slow!(|| {
    |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
    |
   ::: nextest-runner/src/runner/dispatcher.rs:574:17
    |
574 | /                 crate::fire_usdt!(UsdtTestAttemptSlow {
575 | |                     attempt_id: test_instance.id().attempt_id(
576 | |                         self.run_id,
577 | |                         stress_index.map(|s| s.current),
...   |
588 | |                     stress_total: stress_index.and_then(|s| s.total.map(|t| t.get())),
589 | |                 });
    | |__________________- in this macro invocation
    |
    = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
   --> nextest-runner/src/usdt.rs:188:23
    |
188 |           $crate::usdt::usdt_probes::setup__script__done!(|| {
    |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
    |
   ::: nextest-runner/src/runner/dispatcher.rs:503:17
    |
503 | /                 crate::fire_usdt!(UsdtSetupScriptDone {
504 | |                     id: script_id.unique_id(self.run_id, stress_index.map(|s| s.current)),
505 | |                     run_id: self.run_id,
506 | |                     script_id: script_id.to_string(),
...   |
513 | |                     stress_total: stress_index.and_then(|s| s.total.map(|t| t.get())),
514 | |                 });
    | |__________________- in this macro invocation
    |
    = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
   --> nextest-runner/src/usdt.rs:179:23
    |
179 |           $crate::usdt::usdt_probes::setup__script__slow!(|| {
    |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
    |
   ::: nextest-runner/src/runner/dispatcher.rs:460:17
    |
460 | /                 crate::fire_usdt!(UsdtSetupScriptSlow {
461 | |                     id: script_id.unique_id(self.run_id, stress_index.map(|s| s.current)),
462 | |                     run_id: self.run_id,
463 | |                     script_id: script_id.to_string(),
...   |
469 | |                     stress_total: stress_index.and_then(|s| s.total.map(|t| t.get())),
470 | |                 });
    | |__________________- in this macro invocation
    |
    = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)

For more information about this error, try `rustc --explain E0433`.
error: could not compile `nextest-runner` (lib) due to 9 previous errors
```
### Additional context

This appears to be `aarch64-darwin` exclusive issue. I can help with testing patches.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/vhnzn1ld48mmfvjkk3iyfaz0w3b1rciz-source`

### Notify maintainers

@Ekleog @figsoda @matthiasbeyer

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456113
