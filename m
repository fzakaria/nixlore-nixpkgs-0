From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: oxlint on aarch64-darwin
Date: Mon, 10 Aug 2026 04:33:23 +0000
Message-ID: <551003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551003
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```
nix shell "github:NixOS/nixpkgs/nixos-unstable-small#oxlint"
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/340754058

### Relevant log output
```console
Running phase: buildPhase

> oxlint-app@1.77.0 build /nix/var/nix/builds/nix-39515-1858638033/source/apps/oxlint
> pnpm run build-napi-release && pnpm run build-js


> oxlint-app@1.77.0 build-napi-release /nix/var/nix/builds/nix-39515-1858638033/source/apps/oxlint
> pnpm run build-napi --release --features allocator


> oxlint-app@1.77.0 build-napi /nix/var/nix/builds/nix-39515-1858638033/source/apps/oxlint
> napi build --esm --platform --js ./bindings.js --dts ./bindings.d.ts --output-dir src-js --no-dts-cache --release --features allocator

   Compiling proc-macro2 v1.0.107
   Compiling quote v1.0.47
   Compiling unicode-ident v1.0.24
   Compiling serde_core v1.0.229
   Compiling memchr v2.8.3
   Compiling serde v1.0.229
   Compiling cfg-if v1.0.4
   Compiling crossbeam-utils v0.8.21
   Compiling allocator-api2 v0.2.21
   Compiling crossbeam-epoch v0.9.20
   Compiling equivalent v1.0.2
   Compiling itoa v1.0.18
   Compiling rayon-core v1.13.0
   Compiling either v1.16.0
   Compiling hashbrown v0.17.1
   Compiling zmij v1.0.21
   Compiling siphasher v1.0.3
   Compiling thiserror v2.0.18
   Compiling serde_json v1.0.151
   Compiling phf_shared v0.14.0
   Compiling aho-corasick v1.1.4
   Compiling crossbeam-deque v0.8.6
   Compiling regex-syntax v0.8.11
   Compiling syn v2.0.119
   Compiling syn v3.0.3
   Compiling rayon v1.12.0
   Compiling rustversion v1.0.22
   Compiling rustc-hash v2.1.3
   Compiling bitflags v2.13.1
   Compiling owo-colors v4.3.0
   Compiling dragonbox_ecma v0.1.12
   Compiling regex-automata v0.4.16
   Compiling castaway v0.2.4
   Compiling indexmap v2.14.0
   Compiling serde_derive_internals v0.29.1
   Compiling unicode-width v0.2.2
   Compiling percent-encoding v2.3.2
   Compiling serde_derive v1.0.229
   Compiling static_assertions v1.1.0
   Compiling unicode-segmentation v1.13.3
   Compiling oxc-schemars v0.9.1
   Compiling smawk v0.3.3
   Compiling unicode-linebreak v0.1.5
   Compiling regex v1.13.1
   Compiling textwrap v0.16.2
   Compiling thiserror-impl v2.0.18
   Compiling oxc_schemars_derive v0.8.26
   Compiling oxc-miette-derive v3.0.1
   Compiling phf v0.14.0
   Compiling fastrand v2.4.1
   Compiling dyn-clone v1.0.20
   Compiling oxc_data_structures v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_data_structures)
   Compiling oxc_ast_macros v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_ast_macros)
   Compiling oxc_estree v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_estree)
   Compiling phf_generator v0.14.0
   Compiling oxc-miette v3.0.1
   Compiling cow-utils v0.1.3
   Compiling phf_macros v0.14.0
   Compiling synstructure v0.13.2
   Compiling autocfg v1.5.1
   Compiling libc v0.2.186
   Compiling num-traits v0.2.19
   Compiling nonmax v0.5.5
   Compiling zerofrom-derive v0.1.7
   Compiling compact_str v0.10.0
   Compiling oxc_allocator v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_allocator)
   Compiling unicode-id-start v1.4.0
   Compiling zerofrom v0.1.8
   Compiling smallvec v1.15.2
   Compiling oxc_index v5.0.0
   Compiling yoke-derive v0.8.2
   Compiling stable_deref_trait v1.2.1
   Compiling oxc_diagnostics v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_diagnostics)
   Compiling pin-project-lite v0.2.17
   Compiling zerovec-derive v0.11.3
   Compiling displaydoc v0.2.6
   Compiling once_cell v1.21.4
   Compiling cobs v0.3.0
   Compiling oxc_str v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_str)
   Compiling adler2 v2.0.1
   Compiling oxc_span v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_span)
   Compiling futures-sink v0.3.33
   Compiling futures-core v0.3.33
   Compiling miniz_oxide v0.9.1
   Compiling postcard v1.1.3
   Compiling futures-channel v0.3.33
   Compiling yoke v0.8.3
   Compiling oxc_syntax v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_syntax)
   Compiling oxc_regular_expression v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_regular_expression)
   Compiling num-integer v0.1.46
   Compiling futures-macro v0.3.33
   Compiling zerovec v0.11.6
   Compiling oxc-browserslist v3.0.13
   Compiling writeable v0.6.3
   Compiling oxc_ast v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_ast)
   Compiling tinystr v0.8.3
   Compiling napi-build v2.4.0
   Compiling futures-task v0.3.33
   Compiling futures-io v0.3.33
   Compiling litemap v0.8.2
   Compiling slab v0.4.12
   Compiling oxc_compat v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_compat)
   Compiling potential_utf v0.1.5
   Compiling futures-util v0.3.33
   Compiling icu_locale_core v2.2.0
   Compiling num-bigint v0.5.1
   Compiling zerotrie v0.2.4
   Compiling tracing-core v0.1.36
   Compiling icu_properties_data v2.2.0
   Compiling parking_lot_core v0.9.12
   Compiling icu_normalizer_data v2.2.0
   Compiling foldhash v0.1.5
   Compiling utf8_iter v1.0.4
   Compiling hashbrown v0.15.5
   Compiling icu_collections v2.2.0
   Compiling icu_provider v2.2.0
   Compiling tokio-macros v2.7.0
   Compiling foldhash v0.2.0
   Compiling scopeguard v1.2.0
   Compiling shlex v2.0.1
   Compiling fixedbitset v0.5.7
   Compiling ref-cast v1.0.25
   Compiling log v0.4.33
   Compiling find-msvc-tools v0.1.9
   Compiling petgraph v0.8.3
   Compiling cc v1.2.65
   Compiling tokio v1.53.1
   Compiling lock_api v0.4.14
   Compiling hashbrown v0.16.1
   Compiling convert_case v0.11.0
   Compiling futures-executor v0.3.33
   Compiling oxc_ast_visit v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_ast_visit)
   Compiling oxc_ecmascript v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_ecmascript)
   Compiling ref-cast-impl v1.0.25
   Compiling tracing-attributes v0.1.31
   Compiling itertools v0.15.0
   Compiling ryu v1.0.23
   Compiling hashbrown v0.14.5
   Compiling self_cell v1.3.0
   Compiling rustix v1.1.4
   Compiling dashmap v6.2.1
   Compiling oxc_cfg v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_cfg)
   Compiling tracing v0.1.44
   Compiling icu_normalizer v2.2.0
   Compiling halfbrown v0.4.0
   Compiling oxc_jsdoc v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_jsdoc)
   Compiling futures v0.3.33
   Compiling icu_properties v2.2.0
   Compiling cmake v0.1.58
   Compiling float-cmp v0.10.0
   Compiling errno v0.3.14
   Compiling bstr v1.12.3
   Compiling httparse v1.10.1
   Compiling arrayvec v0.7.8
   Compiling same-file v1.0.6
   Compiling borrow-or-share v0.2.4
   Compiling walkdir v2.5.0
   Compiling fast-glob v1.1.0
   Compiling fluent-uri v0.4.1
   Compiling globset v0.4.18
   Compiling idna_adapter v1.2.2
   Compiling libmimalloc-sys2 v0.1.60
   Compiling value-trait v0.12.1
   Compiling oxc_semantic v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_semantic)
   Compiling napi v3.12.0
   Compiling seize v0.5.1
   Compiling libloading v0.9.0
   Compiling semver v1.0.28
   Compiling sync_wrapper v1.0.2
   Compiling getrandom v0.4.3
   Compiling simdutf8 v0.1.5
   Compiling bytes v1.12.0
   Compiling tower-service v0.3.3
   Compiling tower-layer v0.3.3
   Compiling seq-macro v0.3.6
   Compiling tower v0.5.3
   Compiling lazy-regex-proc_macros v3.6.1
   Compiling oxc_parser v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_parser)
   Compiling tokio-util v0.7.18
   Compiling simd-json v0.17.0
   Compiling napi-derive-backend v6.1.1
   Compiling napi-sys v3.3.0
   Compiling papaya v0.2.4
   Compiling ignore v0.4.31
   Compiling ls-types v0.0.3
   Compiling idna v1.1.0
   Compiling compact_str v0.9.1
   Compiling oxc_napi v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_napi)
   Compiling form_urlencoded v1.2.2
   Compiling json-strip-comments v3.1.2
   Compiling is_ci v1.2.0
   Compiling ctor v1.0.7
   Compiling nohash-hasher v0.2.0
   Compiling nodejs-built-in-modules v1.0.0
   Compiling lazy_static v1.5.0
   Compiling sharded-slab v0.1.7
   Compiling oxc_resolver v11.24.2
   Compiling napi-derive v3.6.2
   Compiling supports-color v3.0.2
   Compiling url v2.5.8
   Compiling oxc_estree_tokens v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_estree_tokens)
   Compiling oxc_config v0.0.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_config)
   Compiling oxc_macros v0.0.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_macros)
   Compiling lazy-regex v3.6.1
   Compiling oxc_react_compiler v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_react_compiler)
   Compiling oxc_codegen v0.143.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_codegen)
   Compiling tracing-log v0.2.0
   Compiling oxlint v1.77.0 (/nix/var/nix/builds/nix-39515-1858638033/source/apps/oxlint)
   Compiling rust-lapper v1.3.0
   Compiling javascript-globals v1.5.1
   Compiling bpaf_derive v0.5.26
   Compiling thread_local v1.1.9
   Compiling tower-lsp-server v0.23.0
   Compiling nu-ansi-term v0.50.3
   Compiling constcat v0.6.1
   Compiling language-tags v0.3.2
   Compiling tempfile v3.27.0
   Compiling tracing-subscriber v0.3.23
   Compiling oxc_language_server v1.41.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_language_server)
   Compiling bpaf v0.9.27
   Compiling mimalloc-safe v0.1.64
   Compiling oxc_linter v1.77.0 (/nix/var/nix/builds/nix-39515-1858638033/source/crates/oxc_linter)
    Finished `release` profile [optimized] target(s) in 9m 42s
Internal Error: spawn EPERM
    at ChildProcess.spawn (node:internal/child_process:441:11)
    at spawn (node:child_process:796:9)
    at execFile (node:child_process:349:17)
    at file:///nix/var/nix/builds/nix-39515-1858638033/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@emnapi+runtime@1.11.2_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:1654:3
    at new Promise (<anonymous>)
    at executeProcessIncarnationCommand (file:///nix/var/nix/builds/nix-39515-1858638033/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@emnapi+runtime@1.11.2_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:1653:9)
    at readPosixProcessIncarnation (file:///nix/var/nix/builds/nix-39515-1858638033/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@emnapi+runtime@1.11.2_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:1639:26)
    at readProcessIncarnation (file:///nix/var/nix/builds/nix-39515-1858638033/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@emnapi+runtime@1.11.2_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:1602:9)
    at getCurrentProcessIncarnation (file:///nix/var/nix/builds/nix-39515-1858638033/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@emnapi+runtime@1.11.2_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:1466:16)
    at acquireReconciliationLock (file:///nix/var/nix/builds/nix-39515-1858638033/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@emnapi+runtime@1.11.2_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:826:62)
 ELIFECYCLE  Command failed with exit code 1.
 ELIFECYCLE  Command failed with exit code 1.
/nix/var/nix/builds/nix-39515-1858638033/source/apps/oxlint:
 ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  oxlint-app@1.77.0 build: `pnpm run build-napi-release && pnpm run build-js`
Exit status 1
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/n8gvvb3pdrw59plkwmd397ggzpl415pv-source`

### Notify maintainers

@iamanaws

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
GitHub: https://github.com/NixOS/nixpkgs/issues/551003
