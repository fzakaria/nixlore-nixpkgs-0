From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpgate: enable package for darwin
Date: Fri, 19 Dec 2025 05:57:14 +0000
Message-ID: <472285.c3673660122@nixpkgs.nixlore.dev>
In-Reply-To: <472285@nixpkgs.nixlore.dev>
References: <472285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472285#issuecomment-3673660122
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review wip`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- warpgate

nixpkgs-review output
```
alemonmk@chisa nixpkgs % nix run nixpkgs#nixpkgs-review wip
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
 * [new branch]                master     -> refs/nixpkgs-review/0
$ git worktree add /Users/alemonmk/.cache/nixpkgs-review/rev-fdf8265a3846b004747c2ac0062b467c9323ee85-dirty/nixpkgs fdf8265a3846b004747c2ac0062b467c9323ee85
Preparing worktree (detached HEAD fdf8265a3846)
Updating files: 100% (50283/50283), done.
HEAD is now at fdf8265a3846 epson-tm-t88vi: init at 3.0.0.0 (#446904)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/alemonmk/.cache/nixpkgs-review/rev-fdf8265a3846b004747c2ac0062b467c9323ee85-dirty/nixpkgs nixpkgs-overlays=/tmp/tmpmsf4pu8r -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git --no-pager diff --no-ext-diff --src-prefix=a/ --dst-prefix=b/
python3.13(95048) MallocStackLogging: can't turn off malloc stack logging because it was not enabled.
Applying `nixpkgs` diff...
$ git apply
python3.13(95049) MallocStackLogging: can't turn off malloc stack logging because it was not enabled.
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/alemonmk/.cache/nixpkgs-review/rev-fdf8265a3846b004747c2ac0062b467c9323ee85-dirty/nixpkgs nixpkgs-overlays=/tmp/tmpmsf4pu8r -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
python3.13(95050) MallocStackLogging: can't turn off malloc stack logging because it was not enabled.
--------- Impacted packages on 'x86_64-darwin' ---------
1 package added:
warpgate (init at 0.18.0)

python3.13(95289) MallocStackLogging: can't turn off malloc stack logging because it was not enabled.
warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user

$ nix build --file /nix/store/q0pa9adfryxavlzvifwgpab0hryp90yi-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/alemonmk/.cache/nixpkgs-review/rev-fdf8265a3846b004747c2ac0062b467c9323ee85-dirty/nixpkgs nixpkgs-overlays=/tmp/tmpmsf4pu8r' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --argstr local-system x86_64-darwin --argstr nixpkgs-path /Users/alemonmk/.cache/nixpkgs-review/rev-fdf8265a3846b004747c2ac0062b467c9323ee85-dirty/nixpkgs --argstr nixpkgs-config-path /tmp/tmpowg0bgk9.nix --argstr attrs-path /Users/alemonmk/.cache/nixpkgs-review/rev-fdf8265a3846b004747c2ac0062b467c9323ee85-dirty/attrs.nix
python3.13(95301) MallocStackLogging: can't turn off malloc stack logging because it was not enabled.
python3.13(5663) MallocStackLogging: can't turn off malloc stack logging because it was not enabled.
--------- Report for 'x86_64-darwin' ---------
1 package built:
warpgate

Logs can be found under:
/Users/alemonmk/.cache/nixpkgs-review/rev-fdf8265a3846b004747c2ac0062b467c9323ee85-dirty/logs

python3.13(5665) MallocStackLogging: can't turn off malloc stack logging because it was not enabled.
python3.13(5666) MallocStackLogging: can't turn off malloc stack logging because it was not enabled.

$ /nix/store/dxy727pn5fj608516ywkd59hnv2pnd2j-nix-2.31.2/bin/nix-shell --argstr local-system x86_64-darwin --argstr nixpkgs-path /Users/alemonmk/.cache/nixpkgs-review/rev-fdf8265a3846b004747c2ac0062b467c9323ee85-dirty/nixpkgs --argstr nixpkgs-config-path /tmp/tmpowg0bgk9.nix --argstr attrs-path /Users/alemonmk/.cache/nixpkgs-review/rev-fdf8265a3846b004747c2ac0062b467c9323ee85-dirty/attrs.nix --nix-path 'nixpkgs=/Users/alemonmk/.cache/nixpkgs-review/rev-fdf8265a3846b004747c2ac0062b467c9323ee85-dirty/nixpkgs nixpkgs-overlays=/tmp/tmpmsf4pu8r' /nix/store/q0pa9adfryxavlzvifwgpab0hryp90yi-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
python3.13(5669) MallocStackLogging: can't turn off malloc stack logging because it was not enabled.
```
Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/idgn9bakyrb9jfrciind3dvsm4pmd47b-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/wylllygslacjbk4jfha84agf74vwj3vk-hardcode-version.patch
patching file warpgate-common/src/version.rs
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-95302-1888837961/source/Cargo.lock and /nix/var/nix/builds/nix-95302-1888837961/warpgate-0.18.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 12 --target x86_64-apple-darwin --offline --profile release --features=postgres\,mysql\,sqlite
   Compiling proc-macro2 v1.0.95
   Compiling unicode-ident v1.0.18
   Compiling libc v0.2.172
   Compiling cfg-if v1.0.0
   Compiling version_check v0.9.5
   Compiling typenum v1.19.0
   Compiling autocfg v1.4.0
   Compiling serde v1.0.219
   Compiling subtle v2.6.1
   Compiling memchr v2.7.4
   Compiling const-oid v0.9.6
   Compiling cpufeatures v0.2.17
   Compiling shlex v1.3.0
   Compiling itoa v1.0.15
   Compiling libm v0.2.15
   Compiling bytes v1.10.1
   Compiling generic-array v0.14.7
   Compiling once_cell v1.21.3
   Compiling num-traits v0.2.19
   Compiling zerocopy v0.8.25
   Compiling pin-project-lite v0.2.16
   Compiling futures-core v0.3.31
   Compiling log v0.4.27
   Compiling tracing-core v0.1.33
   Compiling lock_api v0.4.13
   Compiling futures-sink v0.3.31
   Compiling slab v0.4.9
   Compiling quote v1.0.40
   Compiling scopeguard v1.2.0
   Compiling syn v2.0.101
   Compiling jobserver v0.1.33
   Compiling thiserror v2.0.12
   Compiling base64ct v1.6.0
   Compiling getrandom v0.2.16
   Compiling cc v1.2.25
   Compiling socket2 v0.5.10
   Compiling mio v1.0.4
   Compiling signal-hook-registry v1.4.5
   Compiling getrandom v0.3.3
   Compiling rand_core v0.6.4
   Compiling futures-channel v0.3.31
   Compiling dunce v1.0.5
   Compiling pin-utils v0.1.0
   Compiling futures-task v0.3.31
   Compiling futures-io v0.3.31
   Compiling fs_extra v1.3.0
   Compiling core-foundation-sys v0.8.7
   Compiling pem-rfc7468 v0.7.0
   Compiling stable_deref_trait v1.2.0
   Compiling cmake v0.1.54
   Compiling base64 v0.22.1
   Compiling aws-lc-rs v1.13.1
   Compiling untrusted v0.9.0
   Compiling foldhash v0.1.5
   Compiling allocator-api2 v0.2.21
   Compiling equivalent v1.0.2
   Compiling spin v0.9.8
   Compiling pkg-config v0.3.32
   Compiling ryu v1.0.20
   Compiling byteorder v1.5.0
   Compiling untrusted v0.7.1
   Compiling serde_json v1.0.140
   Compiling percent-encoding v2.3.1
   Compiling num-integer v0.1.46
   Compiling litemap v0.8.0
   Compiling aws-lc-sys v0.29.0
   Compiling time-core v0.1.4
   Compiling num-conv v0.1.0
   Compiling hashbrown v0.15.3
   Compiling powerfmt v0.2.0
   Compiling rustls v0.23.27
   Compiling writeable v0.6.1
   Compiling iana-time-zone v0.1.63
   Compiling time-macros v0.2.22
   Compiling num_threads v0.1.7
   Compiling deranged v0.4.0
   Compiling icu_properties_data v2.0.1
   Compiling icu_normalizer_data v2.0.0
   Compiling ppv-lite86 v0.2.21
   Compiling form_urlencoded v1.2.1
   Compiling lazy_static v1.5.0
   Compiling fnv v1.0.7
   Compiling vcpkg v0.2.15
   Compiling utf8_iter v1.0.4
   Compiling indexmap v2.9.0
   Compiling http v1.3.1
   Compiling rand_chacha v0.3.1
   Compiling crossbeam-utils v0.8.21
   Compiling parking_lot_core v0.9.11
   Compiling strsim v0.11.1
   Compiling rand v0.8.5
   Compiling thiserror v1.0.69
   Compiling synstructure v0.13.2
   Compiling ident_case v1.0.1
   Compiling darling_core v0.20.11
   Compiling tinyvec_macros v0.1.1
   Compiling rand_core v0.9.3
   Compiling time v0.3.41
   Compiling httparse v1.10.1
   Compiling tinyvec v1.9.0
   Compiling rand_chacha v0.9.0
   Compiling unicode-bidi v0.3.18
   Compiling num-bigint-dig v0.8.4
   Compiling unicode-properties v0.1.3
   Compiling unicode-normalization v0.1.24
   Compiling rand v0.9.1
   Compiling num-iter v0.1.45
   Compiling ff v0.13.1
   Compiling semver v1.0.26
   Compiling zeroize_derive v1.4.2
   Compiling serde_derive v1.0.219
   Compiling tracing-attributes v0.1.28
   Compiling displaydoc v0.2.5
   Compiling tokio-macros v2.5.0
   Compiling futures-macro v0.3.31
   Compiling thiserror-impl v2.0.12
   Compiling zerofrom-derive v0.1.6
   Compiling yoke-derive v0.8.0
   Compiling zeroize v1.8.1
   Compiling zerovec-derive v0.11.1
   Compiling thiserror-impl v1.0.69
   Compiling darling_macro v0.20.11
   Compiling futures-util v0.3.31
   Compiling tracing v0.1.41
   Compiling rustls-pki-types v1.12.0
   Compiling der v0.7.10
   Compiling zerofrom v0.1.6
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling block-padding v0.3.3
   Compiling tokio v1.45.1
   Compiling digest v0.10.7
   Compiling darling v0.20.11
   Compiling stringprep v0.1.5
   Compiling inout v0.1.4
   Compiling yoke v0.8.0
   Compiling cipher v0.4.4
   Compiling sha2 v0.10.9
   Compiling hmac v0.12.1
   Compiling signature v2.2.0
   Compiling pbkdf2 v0.12.2
   Compiling aes v0.8.4
   Compiling cbc v0.1.2
   Compiling zerovec v0.11.2
   Compiling salsa20 v0.10.2
   Compiling spki v0.7.3
   Compiling zerotrie v0.2.2
   Compiling scrypt v0.11.0
   Compiling hkdf v0.12.4
   Compiling sha1 v0.10.6
   Compiling pkcs5 v0.7.1
   Compiling heck v0.4.1
   Compiling hex v0.4.3
   Compiling adler2 v2.0.0
   Compiling base16ct v0.2.0
   Compiling md-5 v0.10.6
   Compiling universal-hash v0.5.1
   Compiling crypto-bigint v0.5.5
   Compiling miniz_oxide v0.8.8
   Compiling group v0.13.0
   Compiling pkcs8 v0.10.2
   Compiling tinystr v0.8.1
   Compiling potential_utf v0.1.2
   Compiling futures-executor v0.3.31
   Compiling num-bigint v0.4.6
   Compiling icu_collections v2.0.0
   Compiling icu_locale_core v2.0.0
   Compiling pkcs1 v0.7.5
   Compiling sec1 v0.7.3
   Compiling http-body v1.0.1
   Compiling hashlink v0.10.0
   Compiling minimal-lexical v0.2.1
   Compiling opaque-debug v0.3.1
   Compiling nom v7.1.3
   Compiling webpki-roots v1.0.0
   Compiling concurrent-queue v2.5.0
   Compiling icu_provider v2.0.0
   Compiling elliptic-curve v0.13.8
   Compiling security-framework-sys v2.14.0
   Compiling core-foundation v0.10.1
   Compiling icu_properties v2.0.1
   Compiling aho-corasick v1.1.3
   Compiling crc-catalog v2.4.0
   Compiling try-lock v0.2.5
   Compiling regex-syntax v0.8.5
   Compiling atomic-waker v1.1.2
   Compiling parking v2.2.1
   Compiling tower-service v0.3.3
   Compiling data-encoding v2.9.0
   Compiling httpdate v1.0.3
   Compiling smallvec v1.15.0
   Compiling bitflags v2.9.1
   Compiling chrono v0.4.41
   Compiling icu_normalizer v2.0.0
   Compiling either v1.15.0
   Compiling parking_lot v0.12.4
   Compiling uuid v1.17.0
   Compiling idna_adapter v1.2.1
   Compiling serde_urlencoded v0.7.1
   Compiling idna v1.0.3
   Compiling futures-intrusive v0.5.0
   Compiling rusticata-macros v4.1.0
   Compiling security-framework v3.2.0
   Compiling url v2.5.4
   Compiling regex-automata v0.4.9
   Compiling tokio-stream v0.1.17
   Compiling tokio-util v0.7.15
   Compiling event-listener v5.4.0
   Compiling want v0.3.1
   Compiling rsa v0.9.8
   Compiling h2 v0.4.10
   Compiling crc v3.3.0
   Compiling webpki-roots v0.26.11
   Compiling rustc_version v0.4.1
   Compiling polyval v0.6.2
   Compiling rfc6979 v0.4.0
   Compiling asn1-rs-impl v0.2.0
   Compiling crossbeam-queue v0.3.12
   Compiling libz-sys v1.1.22
   Compiling mime v0.3.17
   Compiling hax-lib v0.3.5
   Compiling curve25519-dalek v4.1.3
   Compiling ghash v0.5.1
   Compiling ecdsa v0.16.9
   Compiling rustls-native-certs v0.8.1
   Compiling primeorder v0.13.6
   Compiling ctr v0.9.2
   Compiling aead v0.5.2
   Compiling hax-lib-macros v0.3.5
   Compiling libsqlite3-sys v0.30.1
   Compiling atoi v2.0.0
   Compiling sync_wrapper v1.0.2
   Compiling ipnet v2.11.0
   Compiling cfg_aliases v0.2.1
   Compiling dotenvy v0.15.7
   Compiling aes-gcm v0.10.3
   Compiling nix v0.29.0
   Compiling curve25519-dalek-derive v0.1.1
   Compiling ring v0.17.14
   Compiling proc-macro2-diagnostics v0.10.1
   Compiling crc32fast v1.4.2
   Compiling same-file v1.0.6
   Compiling whoami v1.6.0
   Compiling heck v0.5.0
   Compiling home v0.5.11
   Compiling walkdir v2.5.0
   Compiling hyper v1.6.0
   Compiling regex v1.11.1
   Compiling sea-query-derive v0.4.3
   Compiling http-body-util v0.1.3
   Compiling futures v0.3.31
   Compiling ed25519 v2.2.3
   Compiling inherent v1.0.12
   Compiling flume v0.11.1
   Compiling ordered-float v4.6.0
   Compiling proc-macro-error-attr2 v2.0.0
   Compiling hyper-util v0.1.13
   Compiling libcrux-intrinsics v0.0.4
   Compiling tower-layer v0.3.3
   Compiling yansi v1.0.1
   Compiling toml_datetime v0.6.9
   Compiling winnow v0.7.10
   Compiling rustix v1.0.7
   Compiling object v0.36.7
   Compiling flate2 v1.1.1
   Compiling proc-macro-error2 v2.0.1
   Compiling tower v0.5.2
   Compiling sea-query v0.32.6
   Compiling ed25519-dalek v2.1.1
   Compiling rust-embed-utils v8.7.2
   Compiling libcrux-secrets v0.0.4
   Compiling p256 v0.13.2
   Compiling p384 v0.13.1
   Compiling ssh-encoding v0.2.0
   Compiling errno v0.3.12
   Compiling toml_edit v0.22.26
   Compiling uncased v0.9.10
   Compiling encoding_rs v0.8.35
   Compiling libcrux-sha3 v0.0.4
   Compiling unicase v2.8.1
   Compiling iri-string v0.7.8
   Compiling utf8parse v0.2.2
   Compiling gimli v0.31.1
   Compiling rustversion v1.0.21
   Compiling anstyle-parse v0.2.6
   Compiling mime_guess v2.0.5
   Compiling libcrux-traits v0.0.4
   Compiling proc-macro-crate v3.3.0
   Compiling rust-embed-impl v8.7.2
   Compiling tower-http v0.6.6
   Compiling sea-bae v0.2.1
   Compiling async-compression v0.4.22
   Compiling ouroboros_macro v0.18.5
   Compiling addr2line v0.24.2
   Compiling poly1305 v0.8.0
   Compiling blowfish v0.9.1
   Compiling chacha20 v0.9.1
   Compiling blake2 v0.10.6
   Compiling async-trait v0.1.88
   Compiling tls_codec_derive v0.4.2
   Compiling asn1-rs-derive v0.6.0
   Compiling async-stream-impl v0.3.6
   Compiling password-hash v0.5.0
   Compiling libcrux-platform v0.0.2
   Compiling multer v3.1.0
   Compiling cookie v0.18.1
   Compiling libcrux-ml-kem v0.0.4
   Compiling fastrand v2.3.0
   Compiling anyhow v1.0.98
   Compiling static_assertions v1.1.0
   Compiling anstyle v1.0.10
   Compiling anstyle-query v1.1.2
   Compiling utf-8 v0.7.6
   Compiling rustc-demangle v0.1.24
   Compiling colorchoice v1.0.3
   Compiling is_terminal_polyfill v1.70.1
   Compiling aliasable v0.1.3
   Compiling ref-cast v1.0.24
   Compiling anstream v0.6.18
   Compiling tempfile v3.20.0
   Compiling ouroboros v0.18.5
   Compiling tls_codec v0.4.2
   Compiling asn1-rs v0.7.1
   Compiling async-stream v0.3.6
   Compiling argon2 v0.5.3
   Compiling ssh-cipher v0.2.0
   Compiling bcrypt-pbkdf v0.10.0
   Compiling rust-embed v8.7.2
   Compiling sea-orm-macros v1.1.12
   Compiling p521 v0.13.3
   Compiling serde_path_to_error v0.1.17
   Compiling backtrace v0.3.75
   Compiling serde_with_macros v3.12.0
   Compiling ref-cast-impl v1.0.24
   Compiling headers-core v0.3.0
   Compiling serde_derive_internals v0.29.1
   Compiling ordered-float v2.10.1
   Compiling pem v3.0.5
   Compiling portable-atomic v1.11.1
   Compiling strum v0.26.3
   Compiling unicode-xid v0.2.6
   Compiling dyn-clone v1.0.19
   Compiling unsafe-libyaml v0.2.11
   Compiling md5 v0.7.0
   Compiling clap_lex v0.7.4
   Compiling oid-registry v0.8.1
   Compiling derive_more-impl v1.0.0
   Compiling clap_builder v4.5.39
   Compiling enum_dispatch v0.3.13
   Compiling serde_yaml v0.9.34+deprecated
   Compiling schemars_derive v0.9.0
   Compiling serde_with v3.12.0
   Compiling serde-value v0.7.0
   Compiling internal-russh-forked-ssh-key v0.6.11+upstream-0.6.7
   Compiling generic-array v1.3.5
   Compiling headers v0.4.1
   Compiling rfc7239 v0.1.3
   Compiling poem-derive v3.1.10
   Compiling russh-cryptovec v0.52.0
   Compiling clap_derive v4.5.32
   Compiling matchers v0.2.0
   Compiling russh-util v0.52.0
   Compiling itertools v0.10.5
   Compiling raw-cpuid v11.5.0
   Compiling quick-xml v0.36.2
   Compiling serde_plain v1.0.2
   Compiling simple_asn1 v0.6.3
   Compiling des v0.8.1
   Compiling rustls-pemfile v2.2.0
   Compiling delegate v0.13.3
   Compiling priority-queue v2.5.0
   Compiling sharded-slab v0.1.7
   Compiling thread_local v1.1.8
   Compiling nu-ansi-term v0.50.1
   Compiling wildmatch v2.4.0
   Compiling siphasher v0.3.11
   Compiling base64 v0.21.7
   Compiling hex-literal v0.4.1
   Compiling phf_shared v0.8.0
   Compiling tracing-subscriber v0.3.20
   Compiling clap v4.5.39
   Compiling quanta v0.12.6
   Compiling poem-openapi-derive v5.1.14
   Compiling schemars v0.9.0
   Compiling derive_more v1.0.0
   Compiling der-parser v10.0.0
   Compiling itertools v0.14.0
   Compiling sea-schema-derive v0.3.0
   Compiling git-version-macro v0.3.9
   Compiling spinning_top v0.3.0
   Compiling web-time v1.1.0
   Compiling nonzero_ext v0.3.0
   Compiling glob v0.3.2
   Compiling urlencoding v2.1.3
   Compiling constant_time_eq v0.3.1
   Compiling base32 v0.5.1
   Compiling humantime v2.2.0
   Compiling hwaddr v0.1.7
   Compiling futures-timer v3.0.3
   Compiling humantime-serde v1.1.1
   Compiling totp-rs v5.7.0
   Compiling sea-orm-cli v1.1.12
   Compiling git-version v0.3.9
   Compiling governor v0.10.0
   Compiling sea-schema v0.16.2
   Compiling x509-parser v0.17.0
   Compiling phf v0.8.0
   Compiling unicode-width v0.2.0
   Compiling zstd-sys v2.0.15+zstd.1.5.7
   Compiling shell-words v1.1.0
   Compiling jsonwebtoken v9.3.1
   Compiling webpki v0.22.4
   Compiling console v0.15.11
   Compiling bitflags v1.3.2
   Compiling packet v0.1.4
   Compiling asn1-rs-derive v0.5.1
   Compiling dialoguer v0.11.0
   Compiling zstd-safe v7.2.4
   Compiling fallible-iterator v0.2.0
   Compiling subprocess v0.2.9
   Compiling asn1-rs v0.6.2
   Compiling rust_decimal v1.37.1
   Compiling array-init v2.1.0
   Compiling postgres-protocol v0.6.8
   Compiling oid-registry v0.7.1
   Compiling mysql_common v0.34.1
   Compiling lazy-regex-proc_macros v3.4.1
   Compiling bimap v0.6.3
   Compiling postgres-types v0.2.9
   Compiling arrayvec v0.7.6
   Compiling ansi_term v0.12.1
   Compiling regex-lite v0.1.6
   Compiling derive-new v0.7.0
   Compiling der-parser v9.0.0
   Compiling btoi v0.4.3
   Compiling lazy-regex v3.4.1
   Compiling core2 v0.4.0
   Compiling arraydeque v0.5.1
   Compiling saturating v0.1.0
   Compiling rsasl v2.2.0
   Compiling x509-parser v0.16.0
   Compiling yaml-rust2 v0.10.2
   Compiling warpgate-web v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-web)
   Compiling warpgate-database-protocols v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-database-protocols)
   Compiling yasna v0.5.2
   Compiling filetime v0.2.25
   Compiling fsevent-sys v4.1.0
   Compiling notify-types v2.0.0
   Compiling pathdiff v0.2.3
   Compiling notify v8.0.0
   Compiling tracing-log v0.2.0
   Compiling config v0.15.11
   Compiling zstd v0.13.3
   Compiling rustls-webpki v0.103.3
   Compiling russh v0.55.0
   Compiling rcgen v0.13.2
   Compiling tokio-rustls v0.26.2
   Compiling sqlx-core v0.8.6
   Compiling tungstenite v0.25.0
   Compiling hyper-rustls v0.27.6
   Compiling reqwest v0.12.19
   Compiling tokio-tungstenite v0.25.0
   Compiling pgwire v0.30.2
   Compiling poem v3.1.10
   Compiling sqlx-postgres v0.8.6
   Compiling sqlx-mysql v0.8.6
   Compiling sqlx-sqlite v0.8.6
   Compiling oauth2 v5.0.0
   Compiling openidconnect v4.0.0
   Compiling poem-openapi v5.1.14
   Compiling sqlx v0.8.6
   Compiling sea-query-binder v0.7.0
   Compiling sea-orm v1.1.12
   Compiling warpgate-sso v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-sso)
   Compiling sea-orm-migration v1.1.12
   Compiling warpgate-common v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-common)
   Compiling warpgate-db-entities v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-db-entities)
   Compiling warpgate-db-migrations v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-db-migrations)
warning: enum `SshAuthKind` is never used
  --> warpgate-db-migrations/src/m00007_targets_and_roles.rs:41:14
   |
41 |     pub enum SshAuthKind {
   |              ^^^^^^^^^^^
   |
   = note: `#[warn(dead_code)]` (part of `#[warn(unused)]`) on by default

   Compiling warpgate-core v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-core)
warning: `warpgate-db-migrations` (lib) generated 1 warning
   Compiling warpgate-protocol-ssh v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-protocol-ssh)
   Compiling warpgate-protocol-postgres v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-protocol-postgres)
   Compiling warpgate-protocol-mysql v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-protocol-mysql)
   Compiling warpgate-admin v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-admin)
   Compiling warpgate-protocol-http v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate-protocol-http)
   Compiling warpgate v0.18.0 (/nix/var/nix/builds/nix-95302-1888837961/source/warpgate)
    Finished `release` profile [optimized] target(s) in 15m 47s
warning: the following packages contain code that will be rejected by a future version of Rust: num-bigint-dig v0.8.4
note: to see what the problems were, use the option `--future-incompat-report`, or run `cargo report future-incompatibilities --id 1`
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 15 minutes 51 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/builds/nix-95302-1888837961/ in /nix/store/wzl88qzf8czp587iw84v9s9zvg74nvq1-warpgate-0.18.0...
patching script interpreter paths in /nix/store/wzl88qzf8czp587iw84v9s9zvg74nvq1-warpgate-0.18.0
stripping (with command strip and flags -S) in  /nix/store/wzl88qzf8czp587iw84v9s9zvg74nvq1-warpgate-0.18.0/bin
```
