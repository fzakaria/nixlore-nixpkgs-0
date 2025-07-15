From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: findomain
Date: Tue, 15 Jul 2025 09:39:34 +0000
Message-ID: <425366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425366
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

```
nix-shell -p findomain
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/cj4zi3hfc18r2qakiasnykb7xw31bp77-findomain-9.0.4.drv
building '/nix/store/cj4zi3hfc18r2qakiasnykb7xw31bp77-findomain-9.0.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/dpxi5djjp7v906bhwhsjh95dd4pdjzyx-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/findomain-9.0.4-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling libc v0.2.150
   Compiling proc-macro2 v1.0.70
   Compiling unicode-ident v1.0.12
   Compiling autocfg v1.1.0
   Compiling cfg-if v1.0.0
   Compiling parking_lot_core v0.9.9
   Compiling lock_api v0.4.11
   Compiling futures-core v0.3.29
   Compiling slab v0.4.9
   Compiling quote v1.0.33
   Compiling futures-channel v0.3.29
   Compiling syn v2.0.39
   Compiling futures-task v0.3.29
   Compiling futures-util v0.3.29
   Compiling scopeguard v1.2.0
   Compiling memchr v2.6.4
   Compiling cc v1.0.83
   Compiling smallvec v1.11.2
   Compiling ppv-lite86 v0.2.17
   Compiling openssl-src v300.1.6+3.1.4
   Compiling getrandom v0.2.11
   Compiling pkg-config v0.3.27
   Compiling vcpkg v0.2.15
   Compiling tinyvec_macros v0.1.1
   Compiling syn v1.0.109
   Compiling pin-project-lite v0.2.13
   Compiling tinyvec v1.6.0
   Compiling parking_lot v0.12.1
   Compiling openssl-sys v0.9.96
   Compiling ring v0.17.6
   Compiling log v0.4.20
   Compiling bytes v1.5.0
   Compiling getrandom v0.1.16
   Compiling unicode-normalization v0.1.22
   Compiling num_cpus v1.16.0
   Compiling unicode-bidi v0.3.13
   Compiling once_cell v1.18.0
   Compiling serde v1.0.193
   Compiling socket2 v0.5.5
   Compiling signal-hook-registry v1.4.1
   Compiling mio v0.8.9
   Compiling httparse v1.8.0
   Compiling siphasher v0.3.11
   Compiling tokio-macros v2.2.0
   Compiling futures-macro v0.3.29
   Compiling tracing-attributes v0.1.27
   Compiling serde_derive v1.0.193
   Compiling futures-sink v0.3.29
   Compiling async-trait v0.1.74
   Compiling tokio v1.34.0
   Compiling rand_core v0.6.4
   Compiling thiserror v1.0.50
   Compiling openssl v0.10.60
   Compiling version_check v0.9.4
   Compiling rand_chacha v0.3.1
   Compiling pin-utils v0.1.0
   Compiling futures-io v0.3.29
   Compiling rand v0.8.5
   Compiling thiserror-impl v1.0.50
   Compiling openssl-macros v0.1.1
   Compiling fnv v1.0.7
   Compiling heck v0.4.1
   Compiling native-tls v0.2.11
   Compiling rustls v0.21.9
   Compiling crc32fast v1.3.2
   Compiling typenum v1.17.0
   Compiling byteorder v1.5.0
   Compiling rand_core v0.5.1
   Compiling tracing-core v0.1.32
   Compiling generic-array v0.14.7
   Compiling percent-encoding v2.3.1
   Compiling itoa v1.0.9
   Compiling matches v0.1.10
   Compiling tracing v0.1.40
   Compiling serde_json v1.0.108
   Compiling rand_chacha v0.2.2
   Compiling rand_pcg v0.2.1
   Compiling enum-as-inner v0.6.0
   Compiling autocfg v0.1.8
   Compiling untrusted v0.9.0
   Compiling spin v0.9.8
   Compiling rand_core v0.4.2
   Compiling rand v0.7.3
   Compiling http v0.2.11
   Compiling phf_shared v0.8.0
   Compiling equivalent v1.0.1
   Compiling foreign-types-shared v0.1.1
   Compiling bitflags v1.3.2
   Compiling hashbrown v0.14.3
   Compiling bitflags v2.4.1
   Compiling foreign-types v0.3.2
   Compiling form_urlencoded v1.2.1
   Compiling phf_generator v0.8.0
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling tokio-util v0.7.10
   Compiling indexmap v2.1.0
   Compiling phf_shared v0.10.0
   Compiling try-lock v0.2.4
   Compiling subtle v2.5.0
   Compiling crossbeam-utils v0.8.16
   Compiling adler v1.0.2
   Compiling miniz_oxide v0.7.1
   Compiling digest v0.10.7
   Compiling want v0.3.1
   Compiling phf_generator v0.10.0
   Compiling h2 v0.3.22
   Compiling http-body v0.4.5
   Compiling idna v0.5.0
   Compiling rustls-webpki v0.101.7
   Compiling sct v0.7.1
   Compiling socket2 v0.4.10
   Compiling httpdate v1.0.3
   Compiling convert_case v0.4.0
   Compiling openssl-probe v0.1.5
   Compiling linked-hash-map v0.5.6
   Compiling proc-macro-hack v0.5.20+deprecated
   Compiling match_cfg v0.1.0
   Compiling ryu v1.0.15
   Compiling base64 v0.21.5
   Compiling tower-service v0.3.2
   Compiling hyper v0.14.27
   Compiling hostname v0.3.1
   Compiling url v2.5.0
   Compiling idna v0.4.0
   Compiling rand_core v0.3.1
   Compiling memoffset v0.9.0
   Compiling quick-error v1.2.3
   Compiling ipnet v2.9.0
   Compiling data-encoding v2.5.0
   Compiling new_debug_unreachable v1.0.4
   Compiling lru-cache v0.1.2
   Compiling trust-dns-proto v0.23.2
   Compiling tokio-rustls v0.24.1
   Compiling resolv-conf v0.7.0
   Compiling flate2 v1.0.28
   Compiling tokio-native-tls v0.3.1
   Compiling phf_codegen v0.10.0
   Compiling string_cache_codegen v0.5.2
   Compiling crossbeam-epoch v0.9.15
   Compiling mac v0.1.1
   Compiling precomputed-hash v0.1.1
   Compiling ident_case v1.0.1
   Compiling finl_unicode v1.2.0
   Compiling unicode-width v0.1.11
   Compiling version_check v0.1.5
   Compiling strsim v0.9.3
   Compiling cpufeatures v0.2.11
   Compiling unicase v1.4.2
   Compiling sha2 v0.10.8
   Compiling darling_core v0.10.2
   Compiling rustls-pemfile v1.0.4
   Compiling stringprep v0.1.4
   Compiling trust-dns-resolver v0.23.2
   Compiling futf v0.1.5
   Compiling phf_macros v0.8.0
   Compiling markup5ever v0.11.0
   Compiling async-compression v0.4.5
   Compiling hyper-tls v0.5.0
   Compiling hyper-rustls v0.24.2
   Compiling serde_urlencoded v0.7.1
   Compiling md-5 v0.10.6
   Compiling hmac v0.12.1
   Compiling phf_codegen v0.8.0
   Compiling rand_chacha v0.1.1
   Compiling rand_pcg v0.1.2
   Compiling cssparser v0.27.2
   Compiling backtrace v0.3.69
   Compiling aho-corasick v1.1.2
   Compiling num-traits v0.2.17
   Compiling encoding_rs v0.8.33
   Compiling parking_lot_core v0.8.6
   Compiling dtoa v1.0.9
   Compiling regex-syntax v0.8.2
   Compiling gimli v0.28.1
   Compiling lazy_static v1.4.0
   Compiling mime v0.3.17
   Compiling webpki-roots v0.25.3
   Compiling fallible-iterator v0.2.0
   Compiling utf-8 v0.7.6
   Compiling tendril v0.4.3
   Compiling postgres-protocol v0.6.6
   Compiling addr2line v0.21.0
   Compiling reqwest v0.11.22
   Compiling regex-automata v0.4.3
   Compiling dtoa-short v0.3.4
   Compiling phf v0.8.0
   Compiling selectors v0.22.0
   Compiling darling_macro v0.10.2
   Compiling string_cache v0.8.7
   Compiling phf v0.10.1
   Compiling rand v0.6.5
   Compiling idna v0.1.5
   Compiling futures-executor v0.3.29
   Compiling phf_shared v0.11.2
   Compiling html5ever v0.26.0
   Compiling cssparser-macros v0.6.1
   Compiling log v0.3.9
   Compiling object v0.32.1
   Compiling instant v0.1.12
   Compiling safemem v0.3.3
   Compiling percent-encoding v1.0.1
   Compiling rustc-demangle v0.1.23
   Compiling rustix v0.38.25
   Compiling stable_deref_trait v1.2.0
   Compiling nodrop v0.1.14
   Compiling lexical-core v0.7.6
   Compiling itoa v0.4.8
   Compiling servo_arc v0.1.1
   Compiling url v1.7.2
   Compiling base64 v0.9.3
   Compiling mime v0.2.6
   Compiling phf v0.11.2
   Compiling futures v0.3.29
   Compiling darling v0.10.2
   Compiling crossbeam-deque v0.8.3
   Compiling regex v1.10.2
   Compiling auto_generate_cdp v0.3.4
   Compiling postgres-types v0.2.6
   Compiling textwrap v0.11.0
   Compiling rand_isaac v0.1.1
   Compiling rand_hc v0.1.0
   Compiling rand_xorshift v0.1.1
   Compiling derive_more v0.99.17
   Compiling rand_jitter v0.1.4
   Compiling rand_os v0.1.3
   Compiling idna v0.2.3
   Compiling fxhash v0.2.1
   Compiling enum-as-inner v0.3.4
   Compiling nom v5.1.3
   Compiling time v0.1.45
   Compiling atty v0.2.14
   Compiling whoami v1.4.1
   Compiling rayon-core v1.12.0
   Compiling anyhow v1.0.75
   Compiling arrayvec v0.5.2
   Compiling derive_builder v0.8.1
   Compiling crossbeam-queue v0.3.8
   Compiling static_assertions v1.1.0
   Compiling strsim v0.8.0
   Compiling thin-slice v0.1.1
   Compiling linux-raw-sys v0.4.12
   Compiling vec_map v0.8.2
   Compiling sha1_smol v1.0.0
   Compiling language-tags v0.2.2
   Compiling ansi_term v0.12.1
   Compiling typeable v0.1.2
   Compiling traitobject v0.1.0
   Compiling yaml-rust v0.3.5
error[E0119]: conflicting implementations of trait `Trait` for type `(dyn Send + Sync + 'static)`
  --> /build/findomain-9.0.4-vendor/traitobject-0.1.0/src/impls.rs:72:1
   |
71 | unsafe impl Trait for ::std::marker::Send + Sync { }
   | ------------------------------------------------ first implementation here
72 | unsafe impl Trait for ::std::marker::Send + Send + Sync { }
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ conflicting implementation for `(dyn Send + Sync + 'static)`

error[E0119]: conflicting implementations of trait `Trait` for type `(dyn Send + Sync + 'static)`
  --> /build/findomain-9.0.4-vendor/traitobject-0.1.0/src/impls.rs:73:1
   |
71 | unsafe impl Trait for ::std::marker::Send + Sync { }
   | ------------------------------------------------ first implementation here
72 | unsafe impl Trait for ::std::marker::Send + Send + Sync { }
73 | unsafe impl Trait for ::std::marker::Sync + Send { }
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ conflicting implementation for `(dyn Send + Sync + 'static)`

error[E0119]: conflicting implementations of trait `Trait` for type `(dyn Send + Sync + 'static)`
  --> /build/findomain-9.0.4-vendor/traitobject-0.1.0/src/impls.rs:75:1
   |
71 | unsafe impl Trait for ::std::marker::Send + Sync { }
   | ------------------------------------------------ first implementation here
...
75 | unsafe impl Trait for ::std::marker::Sync + Send + Sync { }
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ conflicting implementation for `(dyn Send + Sync + 'static)`

For more information about this error, try `rustc --explain E0119`.
error: could not compile `traitobject` (lib) due to 3 previous errors
warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/cj4zi3hfc18r2qakiasnykb7xw31bp77-findomain-9.0.4.drv' failed with exit code 101;
       last 25 log lines:
       >    | ------------------------------------------------ first implementation here
       > 72 | unsafe impl Trait for ::std::marker::Send + Send + Sync { }
       >    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ conflicting implementation for `(dyn Send + Sync + 'static)`
       >
       > error[E0119]: conflicting implementations of trait `Trait` for type `(dyn Send + Sync + 'static)`
       >   --> /build/findomain-9.0.4-vendor/traitobject-0.1.0/src/impls.rs:73:1
       >    |
       > 71 | unsafe impl Trait for ::std::marker::Send + Sync { }
       >    | ------------------------------------------------ first implementation here
       > 72 | unsafe impl Trait for ::std::marker::Send + Send + Sync { }
       > 73 | unsafe impl Trait for ::std::marker::Sync + Send { }
       >    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ conflicting implementation for `(dyn Send + Sync + 'static)`
       >
       > error[E0119]: conflicting implementations of trait `Trait` for type `(dyn Send + Sync + 'static)`
       >   --> /build/findomain-9.0.4-vendor/traitobject-0.1.0/src/impls.rs:75:1
       >    |
       > 71 | unsafe impl Trait for ::std::marker::Send + Sync { }
       >    | ------------------------------------------------ first implementation here
       > ...
       > 75 | unsafe impl Trait for ::std::marker::Sync + Send + Sync { }
       >    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ conflicting implementation for `(dyn Send + Sync + 'static)`
       >
       > For more information about this error, try `rustc --explain E0119`.
       > error: could not compile `traitobject` (lib) due to 3 previous errors
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/cj4zi3hfc18r2qakiasnykb7xw31bp77-findomain-9.0.4.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m305283ray2vnd2n01q228lb718kykh2-nixos/nixos`

### Notify maintainers

@Br1ght0ne @figsoda 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425366
