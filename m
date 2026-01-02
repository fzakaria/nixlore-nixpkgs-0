From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: termscp: failing tests
Date: Fri, 02 Jan 2026 17:27:07 +0000
Message-ID: <476308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476308
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Attempting to install termscp on nix-darwin results in test failure causing failure

### Steps to reproduce

nix shell nixpkgs#termscp

### Expected behaviour

Expect test(s) to succeed.

### Screenshots

_No response_

### Relevant log output
```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/p43shv4fk7pj3c74k9r3kldhp9qw6riy-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-72765-234309757/source/Cargo.lock and /nix/var/nix/builds/nix-72765-234309757/termscp-0.19.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 10 --target aarch64-apple-darwin --offline --profile release
[1m[92m   Compiling[0m proc-macro2 v1.0.103
[1m[92m   Compiling[0m unicode-ident v1.0.22
[1m[92m   Compiling[0m quote v1.0.42
[1m[92m   Compiling[0m libc v0.2.178
[1m[92m   Compiling[0m cfg-if v1.0.4
[1m[92m   Compiling[0m log v0.4.29
[1m[92m   Compiling[0m shlex v1.3.0
[1m[92m   Compiling[0m find-msvc-tools v0.1.5
[1m[92m   Compiling[0m itoa v1.0.15
[1m[92m   Compiling[0m memchr v2.7.6
[1m[92m   Compiling[0m bytes v1.11.0
[1m[92m   Compiling[0m pin-project-lite v0.2.16
[1m[92m   Compiling[0m once_cell v1.21.3
[1m[92m   Compiling[0m futures-core v0.3.31
[1m[92m   Compiling[0m bitflags v2.10.0
[1m[92m   Compiling[0m futures-sink v0.3.31
[1m[92m   Compiling[0m pin-utils v0.1.0
[1m[92m   Compiling[0m futures-io v0.3.31
[1m[92m   Compiling[0m zeroize v1.8.2
[1m[92m   Compiling[0m slab v0.4.11
[1m[92m   Compiling[0m version_check v0.9.5
[1m[92m   Compiling[0m typenum v1.19.0
[1m[92m   Compiling[0m futures-channel v0.3.31
[1m[92m   Compiling[0m serde v1.0.228
[1m[92m   Compiling[0m generic-array v0.14.7
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m subtle v2.6.1
[1m[92m   Compiling[0m ryu v1.0.20
[1m[92m   Compiling[0m http v1.4.0
[1m[92m   Compiling[0m futures-task v0.3.31
[1m[92m   Compiling[0m core-foundation-sys v0.8.7
[1m[92m   Compiling[0m tracing-core v0.1.36
[1m[92m   Compiling[0m autocfg v1.5.0
[1m[92m   Compiling[0m equivalent v1.0.2
[1m[92m   Compiling[0m either v1.15.0
[1m[92m   Compiling[0m pkg-config v0.3.32
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m smallvec v1.15.1
[1m[92m   Compiling[0m num-conv v0.1.0
[1m[92m   Compiling[0m time-core v0.1.6
[1m[92m   Compiling[0m http-body v1.0.1
[1m[92m   Compiling[0m serde_core v1.0.228
[1m[92m   Compiling[0m jobserver v0.1.34
[1m[92m   Compiling[0m cc v1.2.50
[1m[92m   Compiling[0m hashbrown v0.16.1
[1m[92m   Compiling[0m http v0.2.12
[1m[92m   Compiling[0m syn v2.0.111
[1m[92m   Compiling[0m indexmap v2.12.1
[1m[92m   Compiling[0m ring v0.17.14
[1m[92m   Compiling[0m httparse v1.10.1
[1m[92m   Compiling[0m signal-hook-registry v1.4.7
[1m[92m   Compiling[0m mio v1.1.1
[1m[92m   Compiling[0m socket2 v0.6.1
[1m[92m   Compiling[0m getrandom v0.2.16
[1m[92m   Compiling[0m icu_normalizer_data v2.1.1
[1m[92m   Compiling[0m powerfmt v0.2.0
[1m[92m   Compiling[0m crypto-common v0.1.7
[1m[92m   Compiling[0m icu_properties_data v2.1.2
[1m[92m   Compiling[0m block-buffer v0.10.4
[1m[92m   Compiling[0m deranged v0.5.5
[1m[92m   Compiling[0m security-framework-sys v2.15.0
[1m[92m   Compiling[0m num_threads v0.1.7
[1m[92m   Compiling[0m time-macros v0.2.24
[1m[92m   Compiling[0m tower-service v0.3.3
[1m[92m   Compiling[0m percent-encoding v2.3.2
[1m[92m   Compiling[0m digest v0.10.7
[1m[92m   Compiling[0m http-body v0.4.6
[1m[92m   Compiling[0m http-body-util v0.1.3
[1m[92m   Compiling[0m vcpkg v0.2.15
[1m[92m   Compiling[0m untrusted v0.9.0
[1m[92m   Compiling[0m synstructure v0.13.2
[1m[92m   Compiling[0m rustversion v1.0.22
[1m[92m   Compiling[0m time v0.3.44
[1m[92m   Compiling[0m try-lock v0.2.5
[1m[92m   Compiling[0m want v0.3.1
[1m[92m   Compiling[0m rand_core v0.6.4
[1m[92m   Compiling[0m errno v0.3.14
[1m[92m   Compiling[0m cmake v0.1.57
[1m[92m   Compiling[0m dunce v1.0.5
[1m[92m   Compiling[0m fs_extra v1.3.0
[1m[92m   Compiling[0m fastrand v2.3.0
[1m[92m   Compiling[0m aws-lc-sys v0.35.0
[1m[92m   Compiling[0m getrandom v0.3.4
[1m[92m   Compiling[0m tokio-macros v2.6.0
[1m[92m   Compiling[0m zerofrom-derive v0.1.6
[1m[92m   Compiling[0m yoke-derive v0.8.1
[1m[92m   Compiling[0m futures-macro v0.3.31
[1m[92m   Compiling[0m zerovec-derive v0.11.2
[1m[92m   Compiling[0m serde_derive v1.0.228
[1m[92m   Compiling[0m displaydoc v0.2.5
[1m[92m   Compiling[0m tokio v1.48.0
[1m[92m   Compiling[0m futures-util v0.3.31
[1m[92m   Compiling[0m tracing-attributes v0.1.31
[1m[92m   Compiling[0m zerofrom v0.1.6
[1m[92m   Compiling[0m tracing v0.1.44
[1m[92m   Compiling[0m rustls-pki-types v1.13.2
[1m[92m   Compiling[0m stable_deref_trait v1.2.1
[1m[92m   Compiling[0m aws-lc-rs v1.15.2
[1m[92m   Compiling[0m outref v0.5.2
[1m[92m   Compiling[0m vsimd v0.8.0
[1m[92m   Compiling[0m base64 v0.22.1
[1m[92m   Compiling[0m yoke v0.8.1
[1m[92m   Compiling[0m base64-simd v0.8.0
[1m[92m   Compiling[0m num-integer v0.1.46
[1m[92m   Compiling[0m bytes-utils v0.1.4
[1m[92m   Compiling[0m thiserror v2.0.17
[1m[92m   Compiling[0m rustix v1.1.2
[1m[92m   Compiling[0m ipnet v2.11.0
[1m[92m   Compiling[0m libz-sys v1.1.23
[1m[92m   Compiling[0m form_urlencoded v1.2.2
[1m[92m   Compiling[0m cpufeatures v0.2.17
[1m[92m   Compiling[0m atomic-waker v1.1.2
[1m[92m   Compiling[0m thiserror-impl v2.0.17
[1m[92m   Compiling[0m core-foundation v0.10.1
[1m[92m   Compiling[0m tokio-util v0.7.17
[1m[92m   Compiling[0m zerovec v0.11.5
[1m[92m   Compiling[0m tower-layer v0.3.3
[1m[92m   Compiling[0m crc32fast v1.5.0
[1m[92m   Compiling[0m aws-smithy-types v1.3.5
[1m[92m   Compiling[0m h2 v0.4.12
[1m[92m   Compiling[0m rustls v0.23.35
[1m[92m   Compiling[0m security-framework v3.5.1
[1m[92m   Compiling[0m aho-corasick v1.1.4
[1m[92m   Compiling[0m regex-syntax v0.8.8
[1m[92m   Compiling[0m aws-smithy-async v1.2.7
[1m[92m   Compiling[0m semver v1.0.27
[1m[92m   Compiling[0m zerocopy v0.8.31
[1m[92m   Compiling[0m regex-automata v0.4.13
[1m[92m   Compiling[0m strsim v0.11.1
[1m[92m   Compiling[0m thiserror v1.0.69
[1m[92m   Compiling[0m ident_case v1.0.1
[1m[92m   Compiling[0m darling_core v0.20.11
[1m[92m   Compiling[0m hyper v1.8.1
[1m[92m   Compiling[0m regex v1.12.2
[1m[92m   Compiling[0m hyper-util v0.1.19
[1m[92m   Compiling[0m aws-smithy-runtime-api v1.9.3
[1m[92m   Compiling[0m rustls-native-certs v0.8.2
[1m[92m   Compiling[0m tinystr v0.8.2
[1m[92m   Compiling[0m h2 v0.3.27
[1m[92m   Compiling[0m webpki-roots v1.0.4
[1m[92m   Compiling[0m thiserror-impl v1.0.69
[1m[92m   Compiling[0m socket2 v0.5.10
[1m[92m   Compiling[0m const-oid v0.9.6
[1m[92m   Compiling[0m litemap v0.8.1
[1m[92m   Compiling[0m writeable v0.6.2
[1m[92m   Compiling[0m httpdate v1.0.3
[1m[92m   Compiling[0m der v0.6.1
[1m[92m   Compiling[0m darling_macro v0.20.11
[1m[92m   Compiling[0m icu_locale_core v2.1.1
[1m[92m   Compiling[0m rustc_version v0.4.1
[1m[92m   Compiling[0m potential_utf v0.1.4
[1m[92m   Compiling[0m zerotrie v0.2.3
[1m[92m   Compiling[0m openssl-sys v0.9.111
[1m[92m   Compiling[0m base64ct v1.8.1
[1m[92m   Compiling[0m spki v0.6.0
[1m[92m   Compiling[0m hyper v0.14.32
[1m[92m   Compiling[0m ppv-lite86 v0.2.21
[1m[92m   Compiling[0m icu_provider v2.1.1
[1m[92m   Compiling[0m icu_collections v2.1.1
[1m[92m   Compiling[0m darling v0.20.11
[1m[92m   Compiling[0m sync_wrapper v1.0.2
[1m[92m   Compiling[0m rustls v0.21.12
[1m[92m   Compiling[0m tower v0.5.2
[1m[92m   Compiling[0m pkcs8 v0.9.0
[1m[92m   Compiling[0m sct v0.7.1
[1m[92m   Compiling[0m rustls-webpki v0.101.7
[1m[92m   Compiling[0m tempfile v3.23.0
[1m[92m   Compiling[0m ff v0.12.1
[1m[92m   Compiling[0m crypto-bigint v0.4.9
[1m[92m   Compiling[0m libssh2-sys v0.3.1
[1m[92m   Compiling[0m base16ct v0.1.1
[1m[92m   Compiling[0m icu_normalizer v2.1.1
[1m[92m   Compiling[0m group v0.12.1
[1m[92m   Compiling[0m sec1 v0.3.0
[1m[92m   Compiling[0m icu_properties v2.1.2
[1m[92m   Compiling[0m aws-smithy-eventstream v0.60.14
[1m[92m   Compiling[0m sha2 v0.10.9
[1m[92m   Compiling[0m hmac v0.12.1
[1m[92m   Compiling[0m anyhow v1.0.100
[1m[92m   Compiling[0m idna_adapter v1.2.1
[1m[92m   Compiling[0m rfc6979 v0.3.1
[1m[92m   Compiling[0m aws-smithy-http v0.62.6
[1m[92m   Compiling[0m elliptic-curve v0.12.3
[1m[92m   Compiling[0m signature v1.6.4
[1m[92m   Compiling[0m core-foundation v0.9.4
[1m[92m   Compiling[0m libgit2-sys v0.18.3+1.9.2
[1m[92m   Compiling[0m parking_lot_core v0.9.12
[1m[92m   Compiling[0m tokio-rustls v0.24.1
[1m[92m   Compiling[0m utf8_iter v1.0.4
[1m[92m   Compiling[0m serde_json v1.0.145
[1m[92m   Compiling[0m idna v1.1.0
[1m[92m   Compiling[0m hyper-rustls v0.24.2
[1m[92m   Compiling[0m ecdsa v0.14.8
[1m[92m   Compiling[0m aws-types v1.3.11
[1m[92m   Compiling[0m aws-credential-types v1.2.11
[1m[92m   Compiling[0m iana-time-zone v0.1.64
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m native-tls v0.2.14
[1m[92m   Compiling[0m rustix v0.38.44
[1m[92m   Compiling[0m signal-hook v0.3.18
[1m[92m   Compiling[0m hex v0.4.3
[1m[92m   Compiling[0m chrono v0.4.42
[1m[92m   Compiling[0m lock_api v0.4.14
[1m[92m   Compiling[0m p256 v0.11.1
[1m[92m   Compiling[0m url v2.5.7
[1m[92m   Compiling[0m security-framework v2.11.1
[1m[92m   Compiling[0m aws-smithy-observability v0.1.5
[1m[92m   Compiling[0m sha1 v0.10.6
[1m[92m   Compiling[0m crypto-bigint v0.5.5
[1m[92m   Compiling[0m unicode-width v0.2.0
[1m[92m   Compiling[0m foldhash v0.1.5
[1m[92m   Compiling[0m ucd-trie v0.1.7
[1m[92m   Compiling[0m allocator-api2 v0.2.21
[1m[92m   Compiling[0m base64 v0.21.7
[1m[92m   Compiling[0m wildmatch v2.6.1
[1m[92m   Compiling[0m hashbrown v0.15.5
[1m[92m   Compiling[0m aws-sigv4 v1.3.7
[1m[92m   Compiling[0m pest v2.8.4
[1m[92m   Compiling[0m parking_lot v0.12.5
[1m[92m   Compiling[0m lazy-regex-proc_macros v3.4.2
[1m[92m   Compiling[0m derive_builder_core v0.20.2
[1m[92m   Compiling[0m openssl-src v300.5.4+3.5.4
[1m[92m   Compiling[0m camino v1.2.2
[1m[92m   Compiling[0m unicode-segmentation v1.12.0
[1m[92m   Compiling[0m crossbeam-utils v0.8.21
[1m[92m   Compiling[0m uuid v1.19.0
[1m[92m   Compiling[0m objc2 v0.6.3
[1m[92m   Compiling[0m mime v0.3.17
[1m[92m   Compiling[0m derive_builder_macro v0.20.2
[1m[92m   Compiling[0m lazy-regex v3.4.2
[1m[92m   Compiling[0m pest_meta v2.8.4
[1m[92m   Compiling[0m signal-hook-mio v0.2.5
[1m[92m   Compiling[0m lru v0.12.5
[1m[92m   Compiling[0m remotefs v0.3.1
[1m[92m   Compiling[0m rand_chacha v0.3.1
[1m[92m   Compiling[0m aws-smithy-json v0.61.9
[1m[92m   Compiling[0m rand_core v0.9.3
[1m[92m   Compiling[0m vergen-lib v0.1.6
[1m[92m   Compiling[0m ordered-float v2.10.1
[1m[92m   Compiling[0m block-padding v0.3.3
[1m[92m   Compiling[0m cfg_aliases v0.2.1
[1m[92m   Compiling[0m bitflags v1.3.2
[1m[92m   Compiling[0m regex-lite v0.1.8
[1m[92m   Compiling[0m paste v1.0.15
[1m[92m   Compiling[0m unicode-width v0.1.14
[1m[92m   Compiling[0m instability v0.3.10
[1m[92m   Compiling[0m heck v0.5.0
[1m[92m   Compiling[0m system-configuration-sys v0.5.0
[1m[92m   Compiling[0m objc2-encode v4.1.0
[1m[92m   Compiling[0m lazy_static v1.5.0
[1m[92m   Compiling[0m k8s-openapi v0.22.0
[1m[92m   Compiling[0m strum_macros v0.26.4
[1m[92m   Compiling[0m convert_case v0.10.0
[1m[92m   Compiling[0m inout v0.1.4
[1m[92m   Compiling[0m serde-value v0.7.0
[1m[92m   Compiling[0m rand_chacha v0.9.0
[1m[92m   Compiling[0m rand v0.8.5
[1m[92m   Compiling[0m pest_generator v2.8.4
[1m[92m   Compiling[0m derive_builder v0.20.2
[1m[92m   Compiling[0m objc2-core-foundation v0.3.2
[1m[92m   Compiling[0m cargo-platform v0.1.9
[1m[92m   Compiling[0m serde_urlencoded v0.7.1
[1m[92m   Compiling[0m castaway v0.2.4
[1m[92m   Compiling[0m vergen v9.0.6
[1m[92m   Compiling[0m pin-project-internal v1.1.10
[1m[92m   Compiling[0m pavao-sys v0.2.16
[1m[92m   Compiling[0m itertools v0.13.0
[1m[92m   Compiling[0m simd-adler32 v0.3.8
[1m[92m   Compiling[0m option-ext v0.2.0
[1m[92m   Compiling[0m byteorder v1.5.0
[1m[92m   Compiling[0m crc-catalog v2.4.0
[1m[92m   Compiling[0m data-encoding v2.9.0
[1m[92m   Compiling[0m utf-8 v0.7.6
[1m[92m   Compiling[0m xmlparser v0.13.6
[1m[92m   Compiling[0m static_assertions v1.1.0
[1m[92m   Compiling[0m home v0.5.12
[1m[92m   Compiling[0m indoc v2.0.7
[1m[92m   Compiling[0m urlencoding v2.1.3
[1m[92m   Compiling[0m pin-project v1.1.10
[1m[92m   Compiling[0m compact_str v0.8.1
[1m[92m   Compiling[0m aws-smithy-xml v0.60.13
[1m[92m   Compiling[0m tungstenite v0.23.0
[1m[92m   Compiling[0m unicode-truncate v1.1.0
[1m[92m   Compiling[0m crc v3.4.0
[1m[92m   Compiling[0m dirs-sys v0.5.0
[1m[92m   Compiling[0m sysinfo v0.34.2
[1m[92m   Compiling[0m pest_derive v2.8.4
[1m[92m   Compiling[0m cargo_metadata v0.19.2
[1m[92m   Compiling[0m strum v0.26.3
[1m[92m   Compiling[0m crossbeam-epoch v0.9.18
[1m[92m   Compiling[0m rand v0.9.2
[1m[92m   Compiling[0m cipher v0.4.4
[1m[92m   Compiling[0m derive_more-impl v2.1.0
[1m[92m   Compiling[0m crossterm v0.28.1
[1m[92m   Compiling[0m tokio-native-tls v0.3.1
[1m[92m   Compiling[0m vergen-git2 v1.0.7
[1m[92m   Compiling[0m md-5 v0.10.6
[1m[92m   Compiling[0m libssh-rs-sys v0.2.6
[1m[92m   Compiling[0m rayon-core v1.13.0
[1m[92m   Compiling[0m litrs v1.0.0
[1m[92m   Compiling[0m portable-atomic v1.12.0
[1m[92m   Compiling[0m adler2 v2.0.1
[1m[92m   Compiling[0m parking v2.2.1
[1m[92m   Compiling[0m unsafe-libyaml v0.2.11
[1m[92m   Compiling[0m cassowary v0.3.0
[1m[92m   Compiling[0m futures-lite v2.6.1
[1m[92m   Compiling[0m miniz_oxide v0.8.9
[1m[92m   Compiling[0m serde_yaml v0.9.34+deprecated
[1m[92m   Compiling[0m ratatui v0.29.0
[1m[92m   Compiling[0m document-features v0.2.12
[1m[92m   Compiling[0m derive_more v2.1.0
[1m[92m   Compiling[0m crc-fast v1.6.0
[1m[92m   Compiling[0m hyper-tls v0.5.0
[1m[92m   Compiling[0m system-configuration v0.5.1
[1m[92m   Compiling[0m crossbeam-deque v0.8.6
[1m[92m   Compiling[0m jsonpath-rust v0.5.1
[1m[92m   Compiling[0m dirs v6.0.0
[1m[92m   Compiling[0m tokio-tungstenite v0.23.1
[1m[92m   Compiling[0m tower v0.4.13
[1m[92m   Compiling[0m aws-smithy-query v0.60.9
[1m[92m   Compiling[0m block2 v0.6.2
[1m[92m   Compiling[0m pavao v0.2.16
[1m[92m   Compiling[0m tower-http v0.5.2
[1m[92m   Compiling[0m rustls-pemfile v1.0.4
[1m[92m   Compiling[0m hyper-timeout v0.5.2
[1m[92m   Compiling[0m xattr v1.6.1
[1m[92m   Compiling[0m secrecy v0.8.0
[1m[92m   Compiling[0m pem v3.0.6
[1m[92m   Compiling[0m rustls-pemfile v2.2.0
[1m[92m   Compiling[0m futures v0.3.31
[1m[92m   Compiling[0m filetime v0.2.26
[1m[92m   Compiling[0m mac-notification-sys v0.6.9
[1m[92m   Compiling[0m vte_generate_state_changes v0.1.2
[1m[92m   Compiling[0m encoding_rs v0.8.35
[1m[92m   Compiling[0m utf8parse v0.2.2
[1m[92m   Compiling[0m sync_wrapper v0.1.2
[1m[92m   Compiling[0m arrayvec v0.7.6
[1m[92m   Compiling[0m bumpalo v3.19.1
[1m[92m   Compiling[0m iri-string v0.7.9
[1m[92m   Compiling[0m zip v2.4.2
[1m[92m   Compiling[0m zopfli v0.8.3
[1m[92m   Compiling[0m vte v0.11.1
[1m[92m   Compiling[0m kube-core v0.92.1
[1m[92m   Compiling[0m tower-http v0.6.8
[1m[92m   Compiling[0m reqwest v0.11.27
[1m[92m   Compiling[0m tar v0.4.44
[1m[92m   Compiling[0m objc2-foundation v0.3.2
[1m[92m   Compiling[0m aws-smithy-checksums v0.63.12
[1m[92m   Compiling[0m crossterm v0.29.0
[1m[92m   Compiling[0m flate2 v1.1.5
[1m[92m   Compiling[0m console v0.15.11
[1m[92m   Compiling[0m tuirealm_derive v2.0.1
[1m[92m   Compiling[0m self_update v0.42.0
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m smawk v0.3.2
[1m[92m   Compiling[0m number_prefix v0.4.0
[1m[92m   Compiling[0m unicode-linebreak v0.1.5
[1m[92m   Compiling[0m debug-helper v0.3.13
[1m[92m   Compiling[0m winnow v0.7.14
[1m[92m   Compiling[0m argh_shared v0.1.13
[1m[92m   Compiling[0m dyn-clone v1.0.20
[1m[92m   Compiling[0m glob v0.3.3
[1m[92m   Compiling[0m tuirealm v3.3.0
[1m[92m   Compiling[0m argh_derive v0.1.13
[1m[92m   Compiling[0m textwrap v0.16.2
[1m[92m   Compiling[0m toml_parser v1.0.6+spec-1.1.0
[1m[92m   Compiling[0m crc-any v2.5.0
[1m[92m   Compiling[0m indicatif v0.17.11
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m rayon v1.11.0
[1m[92m   Compiling[0m rustydav v0.1.3
[1m[92m   Compiling[0m vt100 v0.15.2
[1m[92m   Compiling[0m suppaftp v7.0.7
[1m[92m   Compiling[0m des v0.8.1
[1m[92m   Compiling[0m cbc v0.1.2
[1m[92m   Compiling[0m aes v0.8.4
[1m[92m   Compiling[0m which v4.4.2
[1m[92m   Compiling[0m nucleo-matcher v0.3.1
[1m[92m   Compiling[0m self-replace v1.5.0
[1m[92m   Compiling[0m toml_datetime v0.7.5+spec-1.1.0
[1m[92m   Compiling[0m serde_spanned v1.0.4
[1m[92m   Compiling[0m tiger v0.2.1
[1m[92m   Compiling[0m fsevent-sys v4.1.0
[1m[92m   Compiling[0m rtoolbox v0.0.3
[1m[92m   Compiling[0m bytestring v1.5.0
[1m[92m   Compiling[0m quick-xml v0.31.0
[1m[92m   Compiling[0m quick-xml v0.37.5
[1m[92m   Compiling[0m rust-fuzzy-search v0.1.1
[1m[92m   Compiling[0m pathdiff v0.2.3
[1m[92m   Compiling[0m toml_writer v1.0.6+spec-1.1.0
[1m[92m   Compiling[0m termcolor v1.4.1
[1m[92m   Compiling[0m nonempty v0.9.0
[1m[92m   Compiling[0m notify-types v2.0.0
[1m[92m   Compiling[0m notify v8.2.0
[1m[92m   Compiling[0m simplelog v0.12.2
[1m[92m   Compiling[0m remotefs-webdav v0.2.0
[1m[92m   Compiling[0m toml v0.9.10+spec-1.1.0
[1m[92m   Compiling[0m open v5.3.3
[1m[92m   Compiling[0m argh v0.1.13
[1m[92m   Compiling[0m rpassword v7.4.0
[1m[92m   Compiling[0m magic-crypt v4.0.1
[1m[92m   Compiling[0m nucleo v0.5.0
[1m[92m   Compiling[0m libssh-rs v0.3.6
[1m[92m   Compiling[0m edit v0.1.5
[1m[92m   Compiling[0m notify-rust v4.11.7
[1m[92m   Compiling[0m remotefs-ftp v0.3.0
[1m[92m   Compiling[0m tui-term v0.2.0
[1m[92m   Compiling[0m remotefs-smb v0.3.1
[1m[92m   Compiling[0m tui-realm-stdlib v3.1.0
[1m[92m   Compiling[0m shellexpand v3.1.1
[1m[92m   Compiling[0m keyring v3.6.3
[1m[92m   Compiling[0m hostname v0.4.2
[1m[92m   Compiling[0m uzers v0.12.2
[1m[92m   Compiling[0m content_inspector v0.2.4
[1m[92m   Compiling[0m version-compare v0.2.1
[1m[92m   Compiling[0m whoami v1.6.1
[1m[92m   Compiling[0m bytesize v2.3.1
[1m[92m   Compiling[0m git2 v0.20.3
[1m[92m   Compiling[0m ssh2-config v0.6.2
[1m[92m   Compiling[0m termscp v0.19.1 (/nix/var/nix/builds/nix-72765-234309757/source)
[1m[92m   Compiling[0m remotefs-ssh v0.7.1
[1m[92m   Compiling[0m rustls-webpki v0.103.8
[1m[33mwarning[0m: termscp@0.19.1: could not find repository at '/nix/var/nix/builds/nix-72765-234309757/source'; class=Repository (6); code=NotFound (-3)
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_BRANCH set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_AUTHOR_EMAIL set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_AUTHOR_NAME set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_COUNT set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_DATE set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_MESSAGE set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_TIMESTAMP set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_DESCRIBE set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_SHA set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_DIRTY set to default
[1m[92m   Compiling[0m tokio-rustls v0.26.4
[1m[92m   Compiling[0m hyper-rustls v0.27.7
[1m[92m   Compiling[0m aws-smithy-http-client v1.1.5
[1m[92m   Compiling[0m kube-client v0.92.1
[1m[92m   Compiling[0m reqwest v0.12.26
[1m[92m   Compiling[0m aws-smithy-runtime v1.9.6
[1m[92m   Compiling[0m kube v0.92.1
[1m[92m   Compiling[0m remotefs-kube v0.4.0
[1m[92m   Compiling[0m aws-runtime v1.5.17
[1m[92m   Compiling[0m aws-sdk-ssooidc v1.93.0
[1m[92m   Compiling[0m aws-sdk-sts v1.95.0
[1m[92m   Compiling[0m aws-sdk-sso v1.91.0
[1m[92m   Compiling[0m aws-sdk-s3 v1.118.0
[1m[92m   Compiling[0m aws-config v1.8.12
[1m[92m   Compiling[0m remotefs-aws-s3 v0.4.3
[1m[92m    Finished[0m `release` profile [optimized] target(s) in 3m 21s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 3 minutes 22 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 10 --profile release --features=isolated-tests --target aarch64-apple-darwin --offline -- --skip=cli::remote::test::test_should_make_remote_args_from_one_bookmark_and_one_remote_with_local_dir --skip=cli::remote::test::test_should_make_remote_args_from_two_bookmarks_and_local_dir --skip=cli::remote::test::test_should_make_remote_args_from_two_remotes_and_local_dir --skip=system::auto_update::test::test_should_check_whether_github_api_is_reachable --skip=system::environment::tests::test_system_environment_get_config_dir_err --skip=system::watcher::test::should_poll_file_removed --skip=system::watcher::test::should_poll_file_update --skip=system::watcher::test::should_poll_nothing
[1m[92m   Compiling[0m futures-executor v0.3.31
[1m[92m   Compiling[0m sdd v3.0.10
[1m[92m   Compiling[0m termscp v0.19.1 (/nix/var/nix/builds/nix-72765-234309757/source)
[1m[92m   Compiling[0m serial_test_derive v3.2.0
[1m[92m   Compiling[0m yansi v1.0.1
[1m[92m   Compiling[0m diff v0.1.13
[1m[92m   Compiling[0m futures v0.3.31
[1m[92m   Compiling[0m kube-client v0.92.1
[1m[92m   Compiling[0m scc v2.4.0
[1m[92m   Compiling[0m pretty_assertions v1.4.1
[1m[92m   Compiling[0m serial_test v3.2.0
[1m[33mwarning[0m: termscp@0.19.1: could not find repository at '/nix/var/nix/builds/nix-72765-234309757/source'; class=Repository (6); code=NotFound (-3)
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_BRANCH set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_AUTHOR_EMAIL set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_AUTHOR_NAME set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_COUNT set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_DATE set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_MESSAGE set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_COMMIT_TIMESTAMP set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_DESCRIBE set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_SHA set to default
[1m[33mwarning[0m: termscp@0.19.1: VERGEN_GIT_DIRTY set to default
[1m[92m   Compiling[0m kube v0.92.1
[1m[92m   Compiling[0m remotefs-kube v0.4.0
[1m[92m    Finished[0m `release` profile [optimized] target(s) in 19.26s
[1m[92m     Running[0m unittests src/main.rs (target/aarch64-apple-darwin/release/deps/termscp-278a35ffd6852255)
dyld[84796]: Library not loaded: /nix/var/nix/builds/nix-70761-1069452754/samba-4.22.6/bin/default/lib/replace/libreplace-private-samba.dylib
  Referenced from: <4A10DCEB-655F-39DA-AB0D-3B37CBABBF8E> /nix/store/iv868gs8fxzwdrz5xb5nk75xcki4xz9y-samba-4.22.6/lib/libsmbclient.0.8.0.dylib
  Reason: tried: '/nix/var/nix/builds/nix-70761-1069452754/samba-4.22.6/bin/default/lib/replace/libreplace-private-samba.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/var/nix/builds/nix-70761-1069452754/samba-4.22.6/bin/default/lib/replace/libreplace-private-samba.dylib' (no such file), '/nix/var/nix/builds/nix-70761-1069452754/samba-4.22.6/bin/default/lib/replace/libreplace-private-samba.dylib' (no such file), '/nix/var/nix/builds/nix-72765-234309757/source/target/aarch64-apple-darwin/release/build/aws-lc-sys-6369495908fd19cc/out/libreplace-private-samba.dylib' (no such file), '/nix/var/nix/builds/nix-72765-234309757/source/target/aarch64-apple-darwin/release/build/libssh-rs-sys-bc776283d6df74f9/out/libreplace-private-samba.dylib' (no such file), '/nix/var/nix/builds/nix-72765-234309757/source/target/aarch64-apple-darwin/release/build/libz-sys-559dcece95c93bb9/out/lib/libreplace-private-samba.dylib' (no such file), '/nix/var/nix/builds/nix-72765-234309757/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-ff1bcfb5bb75463c/out/libreplace-private-samba.dylib' (no such file), '/nix/var/nix/builds/nix-72765-234309757/source/target/aarch64-apple-darwin/release/build/ring-60c5b2c401260452/out/libreplace-private-samba.dylib' (no such file), '/nix/var/nix/builds/nix-72765-234309757/source/target/aarch64-apple-darwin/release/deps/libreplace-private-samba.dylib' (no such file), '/nix/var/nix/builds/nix-72765-234309757/source/target/aarch64-apple-darwin/release/libreplace-private-samba.dylib' (no such file), '/nix/store/3jnc85s21452n4hvcsal28bvylgkd7ha-rustc-1.91.1/lib/rustlib/aarch64-apple-darwin/lib/libreplace-private-samba.dylib' (no such file), '/homeless-shelter/lib/libreplace-private-samba.dylib' (no such file), '/usr/local/lib/libreplace-private-samba.dylib' (no such file), '/usr/lib/libreplace-private-samba.dylib' (no such file, not in dyld cache)
[1m[91merror[0m: test failed, to rerun pass `--bin termscp`

Caused by:
  process didn't exit successfully: `/nix/var/nix/builds/nix-72765-234309757/source/target/aarch64-apple-darwin/release/deps/termscp-278a35ffd6852255 '--skip=cli::remote::test::test_should_make_remote_args_from_one_bookmark_and_one_remote_with_local_dir' '--skip=cli::remote::test::test_should_make_remote_args_from_two_bookmarks_and_local_dir' '--skip=cli::remote::test::test_should_make_remote_args_from_two_remotes_and_local_dir' '--skip=system::auto_update::test::test_should_check_whether_github_api_is_reachable' '--skip=system::environment::tests::test_system_environment_get_config_dir_err' '--skip=system::watcher::test::should_poll_file_removed' '--skip=system::watcher::test::should_poll_file_update' '--skip=system::watcher::test::should_poll_nothing'` (signal: 6, SIGABRT: process abort signal)
```
### Additional context

_No response_

### System metadata

 nix-shell -p nix-info --run "nix-info -m"
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
this path will be fetched (1.7 KiB download, 4.3 KiB unpacked):
  /nix/store/vijw5rjhnmvcy4f1h36ipb05vwf3m9lb-nix-info
copying path '/nix/store/vijw5rjhnmvcy4f1h36ipb05vwf3m9lb-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ri19g370fjy8qwsfvg0fh7p6ziqmda4l-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476308
