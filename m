From: "boredsquirrel" <boredsquirrel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sequoia-wot
Date: Tue, 24 Mar 2026 13:27:29 +0000
Message-ID: <503053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503053
X-GitHub-Login: boredsquirrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

install `sequoia-wot` package

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/324988742

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gm7y7v1nb1p0fmiwmm14zivi8fws88xy-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/sequoia-wot-0.12.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release --features=sequoia-openpgp/crypto-nettle
[1m[92m   Compiling[0m proc-macro2 v1.0.85
[1m[92m   Compiling[0m unicode-ident v1.0.12
[1m[92m   Compiling[0m libc v0.2.155
[1m[92m   Compiling[0m autocfg v1.3.0
[1m[92m   Compiling[0m cfg-if v1.0.0
[1m[92m   Compiling[0m rustix v0.38.34
[1m[92m   Compiling[0m pkg-config v0.3.30
[1m[92m   Compiling[0m cc v1.0.99
[1m[92m   Compiling[0m once_cell v1.19.0
[1m[92m   Compiling[0m version_check v0.9.4
[1m[92m   Compiling[0m vcpkg v0.2.15
[1m[92m   Compiling[0m bitflags v2.5.0
[1m[92m   Compiling[0m stable_deref_trait v1.2.0
[1m[92m   Compiling[0m linux-raw-sys v0.4.14
[1m[92m   Compiling[0m lock_api v0.4.12
[1m[92m   Compiling[0m pin-project-lite v0.2.14
[1m[92m   Compiling[0m parking_lot_core v0.9.10
[1m[92m   Compiling[0m regex-syntax v0.8.4
[1m[92m   Compiling[0m quote v1.0.36
[1m[92m   Compiling[0m bytes v1.6.0
[1m[92m   Compiling[0m smallvec v1.13.2
[1m[92m   Compiling[0m litemap v0.7.3
[1m[92m   Compiling[0m syn v2.0.66
[1m[92m   Compiling[0m glob v0.3.1
[1m[92m   Compiling[0m heck v0.4.1
[1m[92m   Compiling[0m writeable v0.5.5
[1m[92m   Compiling[0m openssl-sys v0.9.102
[1m[92m   Compiling[0m num_cpus v1.16.0
[1m[92m   Compiling[0m clang-sys v1.8.1
[1m[92m   Compiling[0m mio v0.8.11
[1m[92m   Compiling[0m socket2 v0.5.7
[1m[92m   Compiling[0m ahash v0.8.11
[1m[92m   Compiling[0m slab v0.4.9
[1m[92m   Compiling[0m futures-core v0.3.30
[1m[92m   Compiling[0m getrandom v0.2.15
[1m[92m   Compiling[0m icu_locid_transform_data v1.5.0
[1m[92m   Compiling[0m zerocopy v0.7.34
[1m[92m   Compiling[0m minimal-lexical v0.2.1
[1m[92m   Compiling[0m memchr v2.7.4
[1m[92m   Compiling[0m openssl v0.10.64
[1m[92m   Compiling[0m foreign-types-shared v0.1.1
[1m[92m   Compiling[0m regex-automata v0.4.7
[1m[92m   Compiling[0m tinyvec_macros v0.1.1
[1m[92m   Compiling[0m thiserror v1.0.61
[1m[92m   Compiling[0m anyhow v1.0.76
[1m[92m   Compiling[0m tinyvec v1.6.0
[1m[92m   Compiling[0m foreign-types v0.3.2
[1m[92m   Compiling[0m nom v7.1.3
[1m[92m   Compiling[0m dirs-sys-next v0.1.2
[1m[92m   Compiling[0m tracing-core v0.1.32
[1m[92m   Compiling[0m libloading v0.8.3
[1m[92m   Compiling[0m crunchy v0.2.2
[1m[92m   Compiling[0m futures-task v0.3.30
[1m[92m   Compiling[0m crossbeam-utils v0.8.20
[1m[92m   Compiling[0m icu_properties_data v1.5.0
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m pin-utils v0.1.0
[1m[92m   Compiling[0m bindgen v0.68.1
[1m[92m   Compiling[0m typenum v1.17.0
[1m[92m   Compiling[0m regex v1.10.5
[1m[92m   Compiling[0m unicode-normalization v0.1.23
[1m[92m   Compiling[0m dirs-next v2.0.0
[1m[92m   Compiling[0m hashbrown v0.14.5
[1m[92m   Compiling[0m unicode-bidi v0.3.15
[1m[92m   Compiling[0m cexpr v0.6.0
[1m[92m   Compiling[0m rustc-hash v1.1.0
[1m[92m   Compiling[0m utf16_iter v1.0.5
[1m[92m   Compiling[0m equivalent v1.0.1
[1m[92m   Compiling[0m itoa v1.0.11
[1m[92m   Compiling[0m tiny-keccak v2.0.2
[1m[92m   Compiling[0m lazycell v1.3.0
[1m[92m   Compiling[0m utf8_iter v1.0.4
[1m[92m   Compiling[0m write16 v1.0.0
[1m[92m   Compiling[0m shlex v1.3.0
[1m[92m   Compiling[0m fastrand v2.1.0
[1m[92m   Compiling[0m peeking_take_while v0.1.2
[1m[92m   Compiling[0m icu_normalizer_data v1.5.0
[1m[92m   Compiling[0m lazy_static v1.4.0
[1m[92m   Compiling[0m siphasher v0.3.11
[1m[92m   Compiling[0m percent-encoding v2.3.1
[1m[92m   Compiling[0m phf_shared v0.10.0
[1m[92m   Compiling[0m form_urlencoded v1.2.1
[1m[92m   Compiling[0m tempfile v3.10.1
[1m[92m   Compiling[0m term v0.7.0
[1m[92m   Compiling[0m indexmap v2.2.6
[1m[92m   Compiling[0m parking_lot v0.12.3
[1m[92m   Compiling[0m futures-channel v0.3.30
[1m[92m   Compiling[0m generic-array v0.14.7
[1m[92m   Compiling[0m fixedbitset v0.4.2
[1m[92m   Compiling[0m utf8parse v0.2.2
[1m[92m   Compiling[0m either v1.12.0
[1m[92m   Compiling[0m serde v1.0.203
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m precomputed-hash v0.1.1
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m bit-vec v0.6.3
[1m[92m   Compiling[0m log v0.4.21
[1m[92m   Compiling[0m new_debug_unreachable v1.0.6
[1m[92m   Compiling[0m ena v0.14.3
[1m[92m   Compiling[0m bit-set v0.5.3
[1m[92m   Compiling[0m itertools v0.11.0
[1m[92m   Compiling[0m string_cache v0.8.7
[1m[92m   Compiling[0m http v0.2.12
[1m[92m   Compiling[0m synstructure v0.13.1
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m anstyle-parse v0.2.4
[1m[92m   Compiling[0m petgraph v0.6.5
[1m[92m   Compiling[0m ascii-canvas v3.0.0
[1m[92m   Compiling[0m rand_core v0.6.4
[1m[92m   Compiling[0m sha1collisiondetection v0.3.4
[1m[92m   Compiling[0m native-tls v0.2.12
[1m[92m   Compiling[0m futures-sink v0.3.30
[1m[92m   Compiling[0m anstyle-query v1.1.0
[1m[92m   Compiling[0m ppv-lite86 v0.2.17
[1m[92m   Compiling[0m anstyle v1.0.6
[1m[92m   Compiling[0m colorchoice v1.0.1
[1m[92m   Compiling[0m lalrpop-util v0.20.2
[1m[92m   Compiling[0m httparse v1.9.3
[1m[92m   Compiling[0m unicode-xid v0.2.4
[1m[92m   Compiling[0m rand_chacha v0.3.1
[1m[92m   Compiling[0m anstream v0.6.13
[1m[92m   Compiling[0m aho-corasick v1.1.3
[1m[92m   Compiling[0m lalrpop v0.20.2
[1m[92m   Compiling[0m zerofrom-derive v0.1.4
[1m[92m   Compiling[0m yoke-derive v0.7.4
[1m[92m   Compiling[0m zerovec-derive v0.10.2
[1m[92m   Compiling[0m displaydoc v0.2.4
[1m[92m   Compiling[0m icu_provider_macros v1.5.0
[1m[92m   Compiling[0m tokio-macros v2.3.0
[1m[92m   Compiling[0m futures-macro v0.3.30
[1m[92m   Compiling[0m zerofrom v0.1.4
[1m[92m   Compiling[0m yoke v0.7.4
[1m[92m   Compiling[0m tracing-attributes v0.1.27
[1m[92m   Compiling[0m zerovec v0.10.2
[1m[92m   Compiling[0m thiserror-impl v1.0.61
[1m[92m   Compiling[0m tokio v1.38.0
[1m[92m   Compiling[0m openssl-macros v0.1.1
[1m[92m   Compiling[0m tinystr v0.7.6
[1m[92m   Compiling[0m icu_collections v1.5.0
[1m[92m   Compiling[0m icu_locid v1.5.0
[1m[92m   Compiling[0m tracing v0.1.40
[1m[92m   Compiling[0m futures-util v0.3.30
[1m[92m   Compiling[0m icu_provider v1.5.0
[1m[92m   Compiling[0m nettle-sys v2.3.0
[1m[92m   Compiling[0m icu_locid_transform v1.5.0
[1m[92m   Compiling[0m icu_properties v1.5.0
[1m[92m   Compiling[0m clap_derive v4.4.7
[1m[92m   Compiling[0m terminal_size v0.3.0
[1m[92m   Compiling[0m tokio-util v0.7.11
[1m[92m   Compiling[0m strsim v0.10.0
[1m[92m   Compiling[0m clap_lex v0.6.0
[1m[92m   Compiling[0m icu_normalizer v1.5.0
[1m[92m   Compiling[0m openssl-probe v0.1.5
[1m[92m   Compiling[0m idna v1.0.0
[1m[92m   Compiling[0m try-lock v0.2.5
[1m[92m   Compiling[0m ipnet v2.9.0
[1m[92m   Compiling[0m url v2.5.1
[1m[92m   Compiling[0m sequoia-openpgp v1.20.0
[1m[92m   Compiling[0m want v0.3.1
[1m[92m   Compiling[0m clap_builder v4.4.18
[1m[92m   Compiling[0m h2 v0.3.26
[1m[92m   Compiling[0m enum-as-inner v0.6.0
[1m[92m   Compiling[0m async-trait v0.1.80
[1m[92m   Compiling[0m rand v0.8.5
[1m[92m   Compiling[0m http-body v0.4.6
[1m[92m   Compiling[0m crossbeam-epoch v0.9.18
[1m[92m   Compiling[0m idna v0.4.0
[1m[92m   Compiling[0m match_cfg v0.1.0
[1m[92m   Compiling[0m data-encoding v2.6.0
[1m[92m   Compiling[0m tower-service v0.3.2
[1m[92m   Compiling[0m futures-io v0.3.30
[1m[92m   Compiling[0m httpdate v1.0.3
[1m[92m   Compiling[0m hickory-proto v0.24.1
[1m[92m   Compiling[0m buffered-reader v1.3.1
[1m[92m   Compiling[0m hostname v0.3.1
[1m[92m   Compiling[0m hyper v0.14.29
[1m[92m   Compiling[0m crossbeam-deque v0.8.5
[1m[92m   Compiling[0m clap v4.4.18
[1m[92m   Compiling[0m nettle v7.4.0
[1m[92m   Compiling[0m tokio-native-tls v0.3.1
[1m[92m   Compiling[0m idna v0.5.0
[1m[92m   Compiling[0m nibble_vec v0.1.0
[1m[92m   Compiling[0m libsqlite3-sys v0.28.0
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m ryu v1.0.18
[1m[92m   Compiling[0m quick-error v1.2.3
[1m[92m   Compiling[0m linked-hash-map v0.5.6
[1m[92m   Compiling[0m xxhash-rust v0.8.10
[1m[92m   Compiling[0m dyn-clone v1.0.17
[1m[92m   Compiling[0m endian-type v0.1.2
[1m[92m   Compiling[0m base64 v0.22.1
[1m[92m   Compiling[0m rayon-core v1.12.1
[1m[92m   Compiling[0m option-ext v0.2.0
[1m[92m   Compiling[0m memsec v0.6.3
[1m[92m   Compiling[0m base64 v0.21.7
[1m[92m   Compiling[0m rustls-pemfile v1.0.4
[1m[92m   Compiling[0m dirs-sys v0.4.1
[1m[92m   Compiling[0m radix_trie v0.2.1
[1m[92m   Compiling[0m lru-cache v0.1.2
[1m[92m   Compiling[0m serde_urlencoded v0.7.1
[1m[92m   Compiling[0m resolv-conf v0.7.0
[1m[92m   Compiling[0m hyper-tls v0.5.0
[1m[92m   Compiling[0m encoding_rs v0.8.34
[1m[92m   Compiling[0m mime v0.3.17
[1m[92m   Compiling[0m roff v0.2.1
[1m[92m   Compiling[0m sync_wrapper v0.1.2
[1m[92m   Compiling[0m clap_mangen v0.2.19
[1m[92m   Compiling[0m hickory-resolver v0.24.1
[1m[92m   Compiling[0m reqwest v0.11.27
[1m[92m   Compiling[0m hickory-client v0.24.1
[1m[92m   Compiling[0m dirs v5.0.1
[1m[92m   Compiling[0m clap_complete v4.4.10
[1m[92m   Compiling[0m fd-lock v4.0.2
[1m[92m   Compiling[0m crossbeam-queue v0.3.11
[1m[92m   Compiling[0m crossbeam-channel v0.5.13
[1m[92m   Compiling[0m hashlink v0.9.1
[1m[92m   Compiling[0m fallible-streaming-iterator v0.1.9
[1m[92m   Compiling[0m fallible-iterator v0.3.0
[1m[92m   Compiling[0m iana-time-zone v0.1.60
[1m[92m   Compiling[0m z-base-32 v0.1.4
[1m[92m   Compiling[0m sequoia-policy-config v0.6.0
[1m[92m   Compiling[0m rayon v1.10.0
[1m[92m   Compiling[0m chrono v0.4.38
[1m[92m   Compiling[0m rusqlite v0.31.0
[1m[92m   Compiling[0m crossbeam v0.8.4
[1m[92m   Compiling[0m openpgp-cert-d v0.3.2
[1m[92m   Compiling[0m sequoia-wot v0.12.0 (/build/source)
[1m[92m   Compiling[0m toml v0.5.11
[1m[92m   Compiling[0m gethostname v0.4.3
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot-authenticate.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot-lookup.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot-identify.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot-list.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot-path.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot.bash"
[1m[33mwarning[0m: sequoia-wot@0.12.0: completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot.fish"
[1m[33mwarning[0m: sequoia-wot@0.12.0: completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/_sq-wot"
[1m[33mwarning[0m: sequoia-wot@0.12.0: completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/_sq-wot.ps1"
[1m[33mwarning[0m: sequoia-wot@0.12.0: completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot.elv"
[1m[92m   Compiling[0m enumber v0.3.1
[1m[92m   Compiling[0m dot-writer v0.1.3
[1m[92m   Compiling[0m sequoia-net v0.28.0
[1m[92m   Compiling[0m sequoia-cert-store v0.6.0
[1m[33mwarning[0m[1m: eliding a lifetime that's named elsewhere is confusing[0m
   [1m[94m--> [0msrc/cert.rs:149:56
    [1m[94m|[0m
[1m[94m149[0m [1m[94m|[0m     pub fn userids<'a>(&'a self) -> impl Iterator<Item=&UserIDSynopsis> + 'a {
    [1m[94m|[0m                         [1m[94m--[0m                             [1m[33m^^^^^^^^^^^^^^^[0m    [1m[94m--[0m [1m[94mthe same lifetime is named here[0m
    [1m[94m|[0m                         [1m[94m|[0m                              [1m[33m|[0m
    [1m[94m|[0m                         [1m[94mthe lifetime is named here[0m     [1m[33mthe same lifetime is elided here[0m
    [1m[94m|[0m
    [1m[94m= [0m[1mhelp[0m: the same lifetime is referred to in inconsistent ways, making the signature confusing
    [1m[94m= [0m[1mnote[0m: `#[warn(mismatched_lifetime_syntaxes)]` on by default
[1m[96mhelp[0m: consistently use `'a`
    [1m[94m|[0m
[1m[94m149[0m [1m[94m| [0m    pub fn userids<'a>(&'a self) -> impl Iterator<Item=&[92m'a [0mUserIDSynopsis> + 'a {
    [1m[94m|[0m                                                         [92m++[0m

[1m[33mwarning[0m[1m: eliding a lifetime that's named elsewhere is confusing[0m
   [1m[94m--> [0msrc/path.rs:155:61
    [1m[94m|[0m
[1m[94m155[0m [1m[94m|[0m     pub fn certificates<'a>(&'a self) -> impl Iterator<Item=&CertSynopsis> + 'a {
    [1m[94m|[0m                              [1m[94m--[0m                             [1m[33m^^^^^^^^^^^^^[0m    [1m[94m--[0m [1m[94mthe same lifetime is named here[0m
    [1m[94m|[0m                              [1m[94m|[0m                              [1m[33m|[0m
    [1m[94m|[0m                              [1m[94mthe lifetime is named here[0m     [1m[33mthe same lifetime is elided here[0m
    [1m[94m|[0m
    [1m[94m= [0m[1mhelp[0m: the same lifetime is referred to in inconsistent ways, making the signature confusing
[1m[96mhelp[0m: consistently use `'a`
    [1m[94m|[0m
[1m[94m155[0m [1m[94m| [0m    pub fn certificates<'a>(&'a self) -> impl Iterator<Item=&[92m'a [0mCertSynopsis> + 'a {
    [1m[94m|[0m                                                              [92m++[0m

[1m[33mwarning[0m[1m: eliding a lifetime that's named elsewhere is confusing[0m
   [1m[94m--> [0msrc/path.rs:170:63
    [1m[94m|[0m
[1m[94m170[0m [1m[94m|[0m     pub fn certifications<'a>(&'a self) -> impl Iterator<Item=&Certification> {
    [1m[94m|[0m                                [1m[94m--[0m [1m[94mthe lifetime is named here[0m  [1m[33m^^^^^^^^^^^^^^[0m [1m[33mthe same lifetime is elided here[0m
    [1m[94m|[0m
    [1m[94m= [0m[1mhelp[0m: the same lifetime is referred to in inconsistent ways, making the signature confusing
[1m[96mhelp[0m: consistently use `'a`
    [1m[94m|[0m
[1m[94m170[0m [1m[94m| [0m    pub fn certifications<'a>(&'a self) -> impl Iterator<Item=&[92m'a [0mCertification> {
    [1m[94m|[0m                                                                [92m++[0m

[1m[33mwarning[0m: `sequoia-wot` (lib) generated 3 warnings (run `cargo fix --lib -p sequoia-wot` to apply 3 suggestions)
[1m[33mwarning[0m[1m: use of deprecated associated function `chrono::DateTime::<Tz>::from_utc`: Use TimeZone::from_utc_datetime() or DateTime::from_naive_utc_and_offset instead[0m
  [1m[94m--> [0msrc/sq-wot.rs:77:33
   [1m[94m|[0m
[1m[94m77[0m [1m[94m|[0m             return Ok(DateTime::from_utc(d, Utc));
   [1m[94m|[0m                                 [1m[33m^^^^^^^^[0m
   [1m[94m|[0m
   [1m[94m= [0m[1mnote[0m: `#[warn(deprecated)]` on by default

[1m[33mwarning[0m[1m: use of deprecated associated function `chrono::DateTime::<Tz>::from_utc`: Use TimeZone::from_utc_datetime() or DateTime::from_naive_utc_and_offset instead[0m
  [1m[94m--> [0msrc/sq-wot.rs:90:33
   [1m[94m|[0m
[1m[94m90[0m [1m[94m|[0m             return Ok(DateTime::from_utc(d.and_time(pad_date_with), Utc));
   [1m[94m|[0m                                 [1m[33m^^^^^^^^[0m

[1m[33mwarning[0m: `sequoia-wot` (bin "sq-wot") generated 2 warnings
[1m[92m    Finished[0m `release` profile [optimized] target(s) in 2m 16s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 2 minutes 16 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 8 --profile release --features=sequoia-openpgp/crypto-nettle --target x86_64-unknown-linux-gnu --offline --
[1m[92m   Compiling[0m regex-automata v0.4.7
[1m[92m   Compiling[0m rand v0.8.5
[1m[92m   Compiling[0m sequoia-openpgp v1.20.0
[1m[92m   Compiling[0m doc-comment v0.3.3
[1m[92m   Compiling[0m predicates-core v1.0.6
[1m[92m   Compiling[0m float-cmp v0.9.0
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot-authenticate.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot-lookup.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot-identify.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot-list.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot-path.1
[1m[33mwarning[0m: sequoia-wot@0.12.0: completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot.bash"
[1m[33mwarning[0m: sequoia-wot@0.12.0: completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot.fish"
[1m[33mwarning[0m: sequoia-wot@0.12.0: completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/_sq-wot"
[1m[33mwarning[0m: sequoia-wot@0.12.0: completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/_sq-wot.ps1"
[1m[33mwarning[0m: sequoia-wot@0.12.0: completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/release/build/sequoia-wot-5b5269cfefb35dce/out/sq-wot.elv"
[1m[92m   Compiling[0m difflib v0.4.0
[1m[92m   Compiling[0m normalize-line-endings v0.3.0
[1m[92m   Compiling[0m termtree v0.4.1
[1m[92m   Compiling[0m wait-timeout v0.2.0
[1m[92m   Compiling[0m predicates-tree v1.0.9
[1m[92m   Compiling[0m hickory-proto v0.24.1
[1m[92m   Compiling[0m quickcheck v1.0.3
[1m[92m   Compiling[0m regex v1.10.5
[1m[92m   Compiling[0m bstr v1.9.1
[1m[92m   Compiling[0m predicates v3.1.0
[1m[92m   Compiling[0m assert_cmd v2.0.13
[1m[92m   Compiling[0m hickory-client v0.24.1
[1m[92m   Compiling[0m hickory-resolver v0.24.1
[1m[92m   Compiling[0m sequoia-net v0.28.0
[1m[92m   Compiling[0m sequoia-policy-config v0.6.0
[1m[92m   Compiling[0m sequoia-cert-store v0.6.0
[1m[92m   Compiling[0m sequoia-wot v0.12.0 (/build/source)
[1m[33mwarning[0m[1m: eliding a lifetime that's named elsewhere is confusing[0m
   [1m[94m--> [0msrc/cert.rs:149:56
    [1m[94m|[0m
[1m[94m149[0m [1m[94m|[0m     pub fn userids<'a>(&'a self) -> impl Iterator<Item=&UserIDSynopsis> + 'a {
    [1m[94m|[0m                         [1m[94m--[0m                             [1m[33m^^^^^^^^^^^^^^^[0m    [1m[94m--[0m [1m[94mthe same lifetime is named here[0m
    [1m[94m|[0m                         [1m[94m|[0m                              [1m[33m|[0m
    [1m[94m|[0m                         [1m[94mthe lifetime is named here[0m     [1m[33mthe same lifetime is elided here[0m
    [1m[94m|[0m
    [1m[94m= [0m[1mhelp[0m: the same lifetime is referred to in inconsistent ways, making the signature confusing
    [1m[94m= [0m[1mnote[0m: `#[warn(mismatched_lifetime_syntaxes)]` on by default
[1m[96mhelp[0m: consistently use `'a`
    [1m[94m|[0m
[1m[94m149[0m [1m[94m| [0m    pub fn userids<'a>(&'a self) -> impl Iterator<Item=&[92m'a [0mUserIDSynopsis> + 'a {
    [1m[94m|[0m                                                         [92m++[0m

[1m[33mwarning[0m[1m: eliding a lifetime that's named elsewhere is confusing[0m
   [1m[94m--> [0msrc/path.rs:155:61
    [1m[94m|[0m
[1m[94m155[0m [1m[94m|[0m     pub fn certificates<'a>(&'a self) -> impl Iterator<Item=&CertSynopsis> + 'a {
    [1m[94m|[0m                              [1m[94m--[0m                             [1m[33m^^^^^^^^^^^^^[0m    [1m[94m--[0m [1m[94mthe same lifetime is named here[0m
    [1m[94m|[0m                              [1m[94m|[0m                              [1m[33m|[0m
    [1m[94m|[0m                              [1m[94mthe lifetime is named here[0m     [1m[33mthe same lifetime is elided here[0m
    [1m[94m|[0m
    [1m[94m= [0m[1mhelp[0m: the same lifetime is referred to in inconsistent ways, making the signature confusing
[1m[96mhelp[0m: consistently use `'a`
    [1m[94m|[0m
[1m[94m155[0m [1m[94m| [0m    pub fn certificates<'a>(&'a self) -> impl Iterator<Item=&[92m'a [0mCertSynopsis> + 'a {
    [1m[94m|[0m                                                              [92m++[0m

[1m[33mwarning[0m[1m: eliding a lifetime that's named elsewhere is confusing[0m
   [1m[94m--> [0msrc/path.rs:170:63
    [1m[94m|[0m
[1m[94m170[0m [1m[94m|[0m     pub fn certifications<'a>(&'a self) -> impl Iterator<Item=&Certification> {
    [1m[94m|[0m                                [1m[94m--[0m [1m[94mthe lifetime is named here[0m  [1m[33m^^^^^^^^^^^^^^[0m [1m[33mthe same lifetime is elided here[0m
    [1m[94m|[0m
    [1m[94m= [0m[1mhelp[0m: the same lifetime is referred to in inconsistent ways, making the signature confusing
[1m[96mhelp[0m: consistently use `'a`
    [1m[94m|[0m
[1m[94m170[0m [1m[94m| [0m    pub fn certifications<'a>(&'a self) -> impl Iterator<Item=&[92m'a [0mCertification> {
    [1m[94m|[0m                                                                [92m++[0m

[1m[33mwarning[0m: `sequoia-wot` (lib) generated 3 warnings (run `cargo fix --lib -p sequoia-wot` to apply 3 suggestions)
[1m[33mwarning[0m[1m: use of deprecated associated function `chrono::DateTime::<Tz>::from_utc`: Use TimeZone::from_utc_datetime() or DateTime::from_naive_utc_and_offset instead[0m
  [1m[94m--> [0msrc/sq-wot.rs:77:33
   [1m[94m|[0m
[1m[94m77[0m [1m[94m|[0m             return Ok(DateTime::from_utc(d, Utc));
   [1m[94m|[0m                                 [1m[33m^^^^^^^^[0m
   [1m[94m|[0m
   [1m[94m= [0m[1mnote[0m: `#[warn(deprecated)]` on by default

[1m[33mwarning[0m[1m: use of deprecated associated function `chrono::DateTime::<Tz>::from_utc`: Use TimeZone::from_utc_datetime() or DateTime::from_naive_utc_and_offset instead[0m
  [1m[94m--> [0msrc/sq-wot.rs:90:33
   [1m[94m|[0m
[1m[94m90[0m [1m[94m|[0m             return Ok(DateTime::from_utc(d.and_time(pad_date_with), Utc));
   [1m[94m|[0m                                 [1m[33m^^^^^^^^[0m

[1m[33mwarning[0m: `sequoia-wot` (bin "sq-wot" test) generated 2 warnings
[1m[33mwarning[0m[1m: struct `Test` is never constructed[0m
  [1m[94m--> [0msrc/testdata.rs:10:12
   [1m[94m|[0m
[1m[94m10[0m [1m[94m|[0m pub struct Test {
   [1m[94m|[0m            [1m[33m^^^^[0m
   [1m[94m|[0m
   [1m[94m= [0m[1mnote[0m: `#[warn(dead_code)]` (part of `#[warn(unused)]`) on by default

[1m[33mwarning[0m: `sequoia-wot` (bin "sq-wot") generated 2 warnings (2 duplicates)
[1m[33mwarning[0m: `sequoia-wot` (lib test) generated 4 warnings (3 duplicates)
[1m[92m    Finished[0m `release` profile [optimized] target(s) in 1m 01s
[1m[92m     Running[0m unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/sequoia_wot-36368968f0d7264e)

running 51 tests
test backward_propagation::tests::multiple_certifications_1 ... ok
test backward_propagation::tests::multiple_userids_3 ... ok
test backward_propagation::tests::multiple_userids_1 ... ok
test backward_propagation::tests::best_via_root ... ok
test backward_propagation::tests::multiple_userids_2 ... ok
test backward_propagation::tests::local_optima ... ok
test certification::test::certification_set_from_certifications ... ok
test backward_propagation::tests::cycle ... ok
test certification::test::depth ... ok
test network::roots::tests::roots ... ok
test backward_propagation::tests::regex_2 ... ok
test backward_propagation::tests::regex_1 ... ok
test priority_queue::tests::duplicates ... ok
test priority_queue::tests::extra ... ok
test network::test::certified_userids ... ok
test network::test::certified_userids_of ... ok
test network::test::third_party_certifications_of ... ok
test priority_queue::tests::pq1 ... ok
test priority_queue::tests::push_pop ... ok
test priority_queue::tests::pq16 ... ok
test priority_queue::tests::simple ... ok
test backward_propagation::tests::roundabout ... ok
test store::tests::backend_boxed ... ok
test priority_queue::tests::pq4 ... ok
test store::cert_store::test::my_own_grandfather ... ok
test store::tests::store_backend_boxed ... ok
test store::tests::store_boxed ... ok
test backward_propagation::tests::regex_3 ... ok
test backward_propagation::tests::simple ... ok
test priority_queue::tests::pq64 ... ok
test store::cert_store::test::cert_store_lifetimes ... ok
test tests::cert_expired ... ok
test store::tests::override_certification ... ok
test tests::certification_liveness ... ok
test tests::cert_revoked_hard ... ok
test tests::isolated_root ... ok
test tests::certifications_revoked ... ok
test tests::cert_revoked_soft ... ok
test tests::cycle ... ok
test tests::limit_depth ... ok
test tests::partially_trusted_roots ... ok
test tests::multiple_userids_3 ... ok
test tests::self_signed ... ok
test tests::zero_trust ... ok
test tests::userid_revoked ... ok
test tests::simple ... ok
test backward_propagation::tests::cliques ... FAILED
test tests::local_optima ... ok
test tests::roundabout ... ok
test tests::cliques ... FAILED
test tests::infinity_and_beyond ... ok

failures:

---- backward_propagation::tests::cliques stdout ----
Network {
  Reference time: SystemTime { tv_sec: 1774358330, tv_nsec: 493427836 }
  Nodes:
    363082E9EEB22E50AD303D8B1BFE9BA3F4ABD40E: <a-0@example.org>
    7974C04E8D5B540D23CD4E62DDFA779D91C69894: <a-1@example.org>
    E61B631D5666BEDC9C254E79A96D991DA47C0A3D: <a-2@example.org>
    4352557BAB73FF95B632EE5D9BD55C9E133E8CBE: <a-3@example.org>
    B927D06D92137EB34FC7D5A725C2C0EE83D6A900: <a-4@example.org>
    2F90C5C53B10DFD4F7DC7DB2D4379A9EAE26A23F: <a-5@example.org>
    3C930447108E6F1AA921D9C0039253EF0EB99104: <a-6@example.org>
    97E408F76A0895461045D75ADC92D65FAF46532D: <a-7@example.org>
    536AD562B9217B9839662056FA61E73C6F5DCB46: <a-8@example.org>
    4797776B2598F97DC9EF94CAFEDC6E5C46AAAB13: <a-9@example.org>
    25D8EAAB894705BB64D4A6A89649EF81AEFE5162: <b-0@example.org>
    46D2F5CED9BD3D63A11DDFEE1BA019506BE67FBB: <b-1@example.org>
    27E35FEB486CBF5B16600270783F1A8FC727FC3D: <b-2@example.org>
    A2C19DD7C9935F8B479B5D030853FDBB900E05B0: <b-3@example.org>
    90A9DD3E7721C2219E8D74DC2AF6A3EE5D75FA3E: <b-4@example.org>
    BB09ECEF50A3763B786B9D8C7E5DB420E40EB11E: <b-5@example.org>
    FD27278B0513F8FDCFB832EF2C7FDC535F06AA14: <b-6@example.org>
    D3644310A3478F6734DC2436AFE885F934BF137C: <b-7@example.org>
    BFC31A69EA9474EB89FCCC2E78C57D9DE95C16F3: <b-8@example.org>
    92BB1A560BFFCCE4717B05DC4696A5C629EA31FA: <b-9@example.org>
    A0CD87582C21743C0E30637F7FADB1C3FEFBFE59: <c-0@example.org>
    5277C14F9D37A0F4D615DD9CCDCC1AC8464C8FE5: <c-1@example.org>
    BE37DBC46AF804289DE684BD10A9BB3023CBF558: <c-2@example.org>
    0FBF9A48A5ABE5CA0094EE490BACD38D2E6D2B43: <c-3@example.org>
    4ED6A531BF6251E7C36C4539F1C5CC27B3D997F1: <c-4@example.org>
    6C70043E19035BD5A8050044EF1030360325BD13: <c-5@example.org>
    568C3762236FBC76854BD4E63AC37BDE31BE65A1: <c-6@example.org>
    28B74AA7C517721C39AC828784ADDB07A1057E9D: <c-7@example.org>
    0C60D434D513C465BC0742AADCC3A27410AE2A3E: <c-8@example.org>
    B42AFD30BB1BDD2EB9EBBDB8D45EE0226D5DF71E: <c-9@example.org>
    C24CC09102D22E38E8393C55166982561E140C03: <d-0@example.org>
    7A80DB5330B7D900D5BD1F82EAD72FF7914078B2: <d-1@example.org>
    16E107A06886C6C1E1A447C7EE47730E5D1D7390: <d-2@example.org>
    A371E1A08AEE19554BD8F6FEF35099007EFDD83E: <d-3@example.org>
    13C8B8DC20209CB0E15564E1FD9D8B015745020B: <d-4@example.org>
    CF701E77B79FEBDEDF88B45558A382317F54D7C5: <d-5@example.org>
    A35BD3AEA72362F5C3A61090A54D5D63B0BFC67B: <d-6@example.org>
    F302B83E90CD6AC3E3C59D3B22877A128B6FAB31: <d-7@example.org>
    BE6C5721EDCBA8174C59D996D6E865A3B88F8881: <d-8@example.org>
    CB0961C16A2629E2855B61437C7A8A82541AF05F: <d-9@example.org>
    D1E9F85CEF6271699FBDE5AB26EFE0E035AC522E: <e-0@example.org>
    C0FFAEDEF0928B181265775A222B480EB43E0AFF: <f-0@example.org>
    D2B0C3835C01B0C120BC540DA4AA8F880BA512B5: <root@example.org>
    CE22ECD282F219AA99598BA3B58A7DA61CA97F55: <target@example.org>
  Edges:
}


thread 'backward_propagation::tests::cliques' (6399) panicked at src/backward_propagation.rs:1221:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- tests::cliques stdout ----
Network {
  Reference time: SystemTime { tv_sec: 1774358330, tv_nsec: 517779447 }
  Nodes:
    363082E9EEB22E50AD303D8B1BFE9BA3F4ABD40E: <a-0@example.org>
    7974C04E8D5B540D23CD4E62DDFA779D91C69894: <a-1@example.org>
    E61B631D5666BEDC9C254E79A96D991DA47C0A3D: <a-2@example.org>
    4352557BAB73FF95B632EE5D9BD55C9E133E8CBE: <a-3@example.org>
    B927D06D92137EB34FC7D5A725C2C0EE83D6A900: <a-4@example.org>
    2F90C5C53B10DFD4F7DC7DB2D4379A9EAE26A23F: <a-5@example.org>
    3C930447108E6F1AA921D9C0039253EF0EB99104: <a-6@example.org>
    97E408F76A0895461045D75ADC92D65FAF46532D: <a-7@example.org>
    536AD562B9217B9839662056FA61E73C6F5DCB46: <a-8@example.org>
    4797776B2598F97DC9EF94CAFEDC6E5C46AAAB13: <a-9@example.org>
    25D8EAAB894705BB64D4A6A89649EF81AEFE5162: <b-0@example.org>
    46D2F5CED9BD3D63A11DDFEE1BA019506BE67FBB: <b-1@example.org>
    27E35FEB486CBF5B16600270783F1A8FC727FC3D: <b-2@example.org>
    A2C19DD7C9935F8B479B5D030853FDBB900E05B0: <b-3@example.org>
    90A9DD3E7721C2219E8D74DC2AF6A3EE5D75FA3E: <b-4@example.org>
    BB09ECEF50A3763B786B9D8C7E5DB420E40EB11E: <b-5@example.org>
    FD27278B0513F8FDCFB832EF2C7FDC535F06AA14: <b-6@example.org>
    D3644310A3478F6734DC2436AFE885F934BF137C: <b-7@example.org>
    BFC31A69EA9474EB89FCCC2E78C57D9DE95C16F3: <b-8@example.org>
    92BB1A560BFFCCE4717B05DC4696A5C629EA31FA: <b-9@example.org>
    A0CD87582C21743C0E30637F7FADB1C3FEFBFE59: <c-0@example.org>
    5277C14F9D37A0F4D615DD9CCDCC1AC8464C8FE5: <c-1@example.org>
    BE37DBC46AF804289DE684BD10A9BB3023CBF558: <c-2@example.org>
    0FBF9A48A5ABE5CA0094EE490BACD38D2E6D2B43: <c-3@example.org>
    4ED6A531BF6251E7C36C4539F1C5CC27B3D997F1: <c-4@example.org>
    6C70043E19035BD5A8050044EF1030360325BD13: <c-5@example.org>
    568C3762236FBC76854BD4E63AC37BDE31BE65A1: <c-6@example.org>
    28B74AA7C517721C39AC828784ADDB07A1057E9D: <c-7@example.org>
    0C60D434D513C465BC0742AADCC3A27410AE2A3E: <c-8@example.org>
    B42AFD30BB1BDD2EB9EBBDB8D45EE0226D5DF71E: <c-9@example.org>
    C24CC09102D22E38E8393C55166982561E140C03: <d-0@example.org>
    7A80DB5330B7D900D5BD1F82EAD72FF7914078B2: <d-1@example.org>
    16E107A06886C6C1E1A447C7EE47730E5D1D7390: <d-2@example.org>
    A371E1A08AEE19554BD8F6FEF35099007EFDD83E: <d-3@example.org>
    13C8B8DC20209CB0E15564E1FD9D8B015745020B: <d-4@example.org>
    CF701E77B79FEBDEDF88B45558A382317F54D7C5: <d-5@example.org>
    A35BD3AEA72362F5C3A61090A54D5D63B0BFC67B: <d-6@example.org>
    F302B83E90CD6AC3E3C59D3B22877A128B6FAB31: <d-7@example.org>
    BE6C5721EDCBA8174C59D996D6E865A3B88F8881: <d-8@example.org>
    CB0961C16A2629E2855B61437C7A8A82541AF05F: <d-9@example.org>
    D1E9F85CEF6271699FBDE5AB26EFE0E035AC522E: <e-0@example.org>
    C0FFAEDEF0928B181265775A222B480EB43E0AFF: <f-0@example.org>
    D2B0C3835C01B0C120BC540DA4AA8F880BA512B5: <root@example.org>
    CE22ECD282F219AA99598BA3B58A7DA61CA97F55: <target@example.org>
  Edges:
}


authenticating: CE22ECD282F219AA99598BA3B58A7DA61CA97F55, <target@example.org>

thread 'tests::cliques' (6437) panicked at src/lib.rs:672:17:
Couldn't authenticate.  Expected: paths:
  0.0. D2B0C3835C01B0C120BC540DA4AA8F880BA512B5
    0.1. 363082E9EEB22E50AD303D8B1BFE9BA3F4ABD40E
    0.2. 7974C04E8D5B540D23CD4E62DDFA779D91C69894
    0.3. 25D8EAAB894705BB64D4A6A89649EF81AEFE5162
    0.4. 46D2F5CED9BD3D63A11DDFEE1BA019506BE67FBB
    0.5. A0CD87582C21743C0E30637F7FADB1C3FEFBFE59
    0.6. 5277C14F9D37A0F4D615DD9CCDCC1AC8464C8FE5
    0.7. C24CC09102D22E38E8393C55166982561E140C03
    0.8. 7A80DB5330B7D900D5BD1F82EAD72FF7914078B2
    0.9. D1E9F85CEF6271699FBDE5AB26EFE0E035AC522E
    0.10. C0FFAEDEF0928B181265775A222B480EB43E0AFF
    0.11. CE22ECD282F219AA99598BA3B58A7DA61CA97F55


failures:
    backward_propagation::tests::cliques
    tests::cliques

test result: FAILED. 49 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.29s

[1m[91merror[0m: test failed, to rerun pass `--lib`
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

@doronbehar @Cryolitia

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503053
