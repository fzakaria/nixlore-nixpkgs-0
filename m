From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: watchexec (aarch64-darwin)
Date: Sat, 18 Jul 2026 18:01:49 +0000
Message-ID: <543288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543288
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```console
$ nix build github:nixos/nixpkgs/61b7c44c4073f0b827768aff0049561b5110ea5a#watchexec
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337091626

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/cfv9fhc0fkj57y7c8zgf45lnlg0pa9wf-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-53011-1626862252/source/Cargo.lock and /nix/var/nix/builds/nix-53011-1626862252/watchexec-2.5.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 16 --target aarch64-apple-darwin --offline --profile release
   Compiling libc v0.2.182
   Compiling proc-macro2 v1.0.106
   Compiling unicode-ident v1.0.24
   Compiling quote v1.0.44
   Compiling memchr v2.8.0
   Compiling serde_core v1.0.228
   Compiling cfg-if v1.0.4
   Compiling thiserror v2.0.18
   Compiling regex-syntax v0.8.10
   Compiling smallvec v1.15.1
   Compiling rustix v1.1.4
   Compiling once_cell v1.21.3
   Compiling autocfg v1.5.0
   Compiling pin-project-lite v0.2.17
   Compiling parking_lot_core v0.9.12
   Compiling cfg_aliases v0.2.1
   Compiling fastrand v2.3.0
   Compiling tinyvec_macros v0.1.1
   Compiling scopeguard v1.2.0
   Compiling same-file v1.0.6
   Compiling crossbeam-utils v0.8.21
   Compiling lock_api v0.4.14
   Compiling tinyvec v1.10.0
   Compiling itoa v1.0.17
   Compiling walkdir v2.5.0
   Compiling typenum v1.19.0
   Compiling aho-corasick v1.1.4
   Compiling version_check v0.9.5
   Compiling log v0.4.29
   Compiling unicode-normalization v0.1.25
   Compiling gix-trace v0.1.18
   Compiling futures-core v0.3.32
   Compiling simd-adler32 v0.3.8
   Compiling serde v1.0.228
   Compiling generic-array v0.14.7
   Compiling adler2 v2.0.1
   Compiling miniz_oxide v0.8.9
   Compiling gix-utils v0.3.1
   Compiling object v0.37.3
   Compiling regex-automata v0.4.14
   Compiling hashbrown v0.16.1
   Compiling futures-io v0.3.32
   Compiling tracing-core v0.1.36
   Compiling gimli v0.32.3
   Compiling errno v0.3.14
   Compiling signal-hook-registry v1.4.8
   Compiling shlex v1.3.0
   Compiling parking_lot v0.12.5
   Compiling heapless v0.8.0
   Compiling find-msvc-tools v0.1.9
   Compiling prodash v30.0.1
   Compiling futures-sink v0.3.32
   Compiling byteorder v1.5.0
   Compiling futures-channel v0.3.32
   Compiling hash32 v0.3.1
   Compiling cc v1.2.56
   Compiling cpufeatures v0.2.17
   Compiling getrandom v0.4.1
   Compiling futures-task v0.3.32
   Compiling slab v0.4.12
   Compiling owo-colors v4.3.0
   Compiling time-core v0.1.8
   Compiling stable_deref_trait v1.2.1
   Compiling crc32fast v1.5.0
   Compiling rustc-demangle v0.1.27
   Compiling num-conv v0.2.0
   Compiling time-macros v0.2.27
   Compiling addr2line v0.25.1
   Compiling bstr v1.12.1
   Compiling mio v1.1.1
   Compiling socket2 v0.6.2
   Compiling memoffset v0.9.1
   Compiling syn v2.0.117
   Compiling is_ci v1.2.0
   Compiling bytes v1.11.1
   Compiling unicode-linebreak v0.1.5
   Compiling unicode-width v0.2.2
   Compiling supports-color v3.0.2
   Compiling textwrap v0.16.2
   Compiling nix v0.30.1
   Compiling nix v0.31.2
   Compiling jiff v0.2.22
   Compiling bitflags v2.11.0
   Compiling supports-unicode v3.0.0
   Compiling supports-hyperlinks v3.2.0
   Compiling unicode-width v0.1.14
   Compiling crossbeam-epoch v0.9.18
   Compiling crypto-common v0.1.7
   Compiling block-buffer v0.10.4
   Compiling winnow v0.7.14
   Compiling digest v0.10.7
   Compiling objc2 v0.6.4
   Compiling sha1 v0.10.6
   Compiling utf8parse v0.2.2
   Compiling parking v2.2.1
   Compiling sha1-checked v0.10.0
   Compiling siphasher v1.0.2
   Compiling rand_core v0.6.4
   Compiling equivalent v1.0.2
   Compiling indexmap v2.13.0
   Compiling rand v0.8.5
   Compiling terminal_size v0.4.3
   Compiling faster-hex v0.10.0
   Compiling phf_shared v0.11.3
   Compiling anstyle-parse v0.2.7
   Compiling crossbeam-deque v0.8.6
   Compiling tempfile v3.26.0
   Compiling zmij v1.0.21
   Compiling powerfmt v0.2.0
   Compiling anstyle v1.0.13
   Compiling objc2-encode v4.1.0
   Compiling anstyle-query v1.1.5
   Compiling colorchoice v1.0.4
   Compiling is_terminal_polyfill v1.70.2
   Compiling deranged v0.5.8
   Compiling phf_generator v0.11.3
   Compiling anstream v0.6.21
   Compiling concurrent-queue v2.5.0
   Compiling memmap2 v0.9.10
   Compiling num-traits v0.2.19
   Compiling clap_lex v1.0.0
   Compiling serde_json v1.0.149
   Compiling strsim v0.11.1
   Compiling heck v0.5.0
   Compiling clap_builder v4.5.60
   Compiling time v0.3.47
   Compiling thiserror-impl v2.0.18
   Compiling serde_derive v1.0.228
   Compiling futures-macro v0.3.32
   Compiling backtrace v0.3.76
   Compiling tokio-macros v2.6.0
   Compiling tracing-attributes v0.1.31
   Compiling miette-derive v7.6.0
   Compiling futures-util v0.3.32
   Compiling backtrace-ext v0.2.1
   Compiling toml_parser v1.0.9+spec-1.1.0
   Compiling tokio v1.49.0
   Compiling clap_derive v4.5.55
   Compiling toml_datetime v0.7.5+spec-1.1.0
   Compiling serde_spanned v1.0.4
   Compiling event-listener v4.0.3
   Compiling tracing v0.1.44
   Compiling miette v7.6.0
   Compiling phf_codegen v0.11.3
   Compiling gix-validate v0.10.1
   Compiling gix-date v0.12.1
   Compiling gix-sec v0.12.2
   Compiling gix-path v0.10.22
   Compiling gix-actor v0.37.1
   Compiling globset v0.4.18
   Compiling gix-features v0.45.2
   Compiling gix-config-value v0.16.0
   Compiling fsevent-sys v4.1.0
   Compiling nibble_vec v0.1.0
   Compiling gix-fs v0.18.2
   Compiling gix-hash v0.21.2
   Compiling gix-glob v0.23.0
   Compiling gix-hashtable v0.11.0
   Compiling gix-tempfile v20.0.1
   Compiling gix-object v0.54.1
   Compiling unicode-bom v2.0.3
   Compiling libm v0.2.16
   Compiling rayon-core v1.13.0
   Compiling core-foundation-sys v0.8.7
   Compiling gix-lock v20.0.1
   Compiling endian-type v0.2.0
   Compiling toml_writer v1.0.6+spec-1.1.0
   Compiling notify-types v2.1.0
   Compiling watchexec-signals v5.0.1 (/nix/var/nix/builds/nix-53011-1626862252/source/crates/signals)
   Compiling normalize-path v0.2.1
   Compiling semver v1.0.27
   Compiling toml v0.9.12+spec-1.1.0
   Compiling rustc_version v0.4.1
   Compiling radix_trie v0.3.0
   Compiling futures-executor v0.3.32
   Compiling iana-time-zone v0.1.65
   Compiling clap v4.5.60
   Compiling futures v0.3.32
   Compiling watchexec-events v6.1.0 (/nix/var/nix/builds/nix-53011-1626862252/source/crates/events)
   Compiling notify v8.2.0
   Compiling ignore v0.4.25
   Compiling terminfo v0.9.0
   Compiling flate2 v1.1.9
   Compiling async-priority-channel v0.2.0
   Compiling objc2-core-foundation v0.3.2
   Compiling block2 v0.6.2
   Compiling gix-ref v0.57.0
   Compiling mac-notification-sys v0.6.9
   Compiling fs-err v2.11.0
   Compiling nix v0.29.0
   Compiling dyn-clone v1.0.20
   Compiling thiserror v1.0.69
   Compiling lazy_static v1.5.0
   Compiling atomic-take v1.1.0
   Compiling minimal-lexical v0.2.1
   Compiling dunce v1.0.5
   Compiling signal-hook v0.3.18
   Compiling typed-arena v2.0.2
   Compiling sharded-slab v0.1.7
   Compiling chrono v0.4.44
   Compiling jaq-core v2.2.1
   Compiling gix-config v0.50.0
   Compiling nom v7.1.3
   Compiling embed-resource v3.0.6
   Compiling tokio-stream v0.1.18
   Compiling process-wrap v9.1.0
   Compiling objc2-foundation v0.3.2
   Compiling project-origins v1.4.2 (/nix/var/nix/builds/nix-53011-1626862252/source/crates/project-origins)
   Compiling watchexec-supervisor v5.2.0 (/nix/var/nix/builds/nix-53011-1626862252/source/crates/supervisor)
   Compiling ignore-files v3.0.5 (/nix/var/nix/builds/nix-53011-1626862252/source/crates/ignore-files)
   Compiling bosion v2.0.0 (/nix/var/nix/builds/nix-53011-1626862252/source/crates/bosion)
   Compiling phf v0.11.3
   Compiling tracing-serde v0.2.0
   Compiling thiserror-impl v1.0.69
   Compiling blake3 v1.8.3
   Compiling matchers v0.2.0
   Compiling tracing-log v0.2.0
   Compiling thread_local v1.1.9
   Compiling fnv v1.0.7
   Compiling base64 v0.22.1
   Compiling watchexec v8.2.0 (/nix/var/nix/builds/nix-53011-1626862252/source/crates/lib)
   Compiling nu-ansi-term v0.50.3
   Compiling option-ext v0.2.0
   Compiling regex-lite v0.1.9
   Compiling env_home v0.1.0
   Compiling urlencoding v2.1.3
   Compiling which v8.0.0
   Compiling tracing-subscriber v0.3.22
   Compiling dirs-sys v0.5.0
   Compiling watchexec-cli v2.5.1 (/nix/var/nix/builds/nix-53011-1626862252/source/crates/cli)
   Compiling clap_complete v4.5.66
   Compiling jaq-std v2.1.2
   Compiling futures-lite v2.6.1
   Compiling watchexec-filterer-ignore v7.0.0 (/nix/var/nix/builds/nix-53011-1626862252/source/crates/filterer/ignore)
   Compiling crossbeam-channel v0.5.15
   Compiling os_str_bytes v7.1.1
   Compiling foldhash v0.1.5
   Compiling arrayref v0.3.9
   Compiling arrayvec v0.7.6
   Compiling hashbrown v0.14.5
   Compiling roff v0.2.2
   Compiling hifijson v0.2.3
   Compiling constant_time_eq v0.4.2
   Compiling argfile v0.2.1
   Compiling tracing-appender v0.2.4
   Compiling clap_mangen v0.2.31
   Compiling watchexec-filterer-globset v8.0.0 (/nix/var/nix/builds/nix-53011-1626862252/source/crates/filterer/globset)
   Compiling pid1 v0.1.5
   Compiling jaq-json v1.1.3
   Compiling clap_complete_nushell v4.5.10
warning: watchexec-cli@2.5.1: git info gathering failed: no git repository found
   Compiling dirs v6.0.0
   Compiling humantime v2.3.0
   Compiling dashmap v6.1.0
   Compiling termcolor v1.4.1
   Compiling clearscreen v4.0.5
   Compiling listenfd v1.0.2
   Compiling test-socketfd v0.0.0 (/nix/var/nix/builds/nix-53011-1626862252/source/crates/test-socketfd)
   Compiling notify-rust v4.12.0
error: linking with `/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/cc" "<1 object files omitted>" "/nix/var/nix/builds/nix-53011-1626862252/source/target/aarch64-apple-darwin/release/deps/rustcFl9SeZ/{libblake3-06dc0ff527b8335b,libmac_notification_sys-ee7f0e941efcc239}.rlib" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-*.rlib" "-framework" "CoreFoundation" "-framework" "AppKit" "-framework" "Foundation" "-framework" "CoreFoundation" "-lSystem" "-lobjc" "-framework" "Foundation" "-framework" "CoreFoundation" "-framework" "CoreServices" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-L" "/nix/var/nix/builds/nix-53011-1626862252/source/target/aarch64-apple-darwin/release/build/blake3-8a14bf5b28dd08e2/out" "-L" "/nix/var/nix/builds/nix-53011-1626862252/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-d2a9388d04c25bda/out" "-o" "/nix/var/nix/builds/nix-53011-1626862252/source/target/aarch64-apple-darwin/release/deps/watchexec-5e90d1b6bdb97e8b" "-Wl,-dead_strip" "-nodefaultlibs" "/nix/var/nix/builds/nix-53011-1626862252/source/target/aarch64-apple-darwin/release/deps/watchexec_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292: 54859 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
          clang: error: linker command failed with exit code 133 (use -v to see invocation)
          

warning: watchexec-cli@2.5.1: git info gathering failed: no git repository found
error: could not compile `watchexec-cli` (bin "watchexec") due to 1 previous error
```
### Additional context

Related `clang: error: linker command failed with exit code 133` / ld `Trace/BPT trap: 5` errors: <https://github.com/NixOS/nixpkgs/issues/540408#issuecomment-4948425418>

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source`

### Notify maintainers

@michalrus
@Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/543288
