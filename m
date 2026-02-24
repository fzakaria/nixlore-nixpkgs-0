From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tree-sitter with `webUISupport` flag
Date: Tue, 24 Feb 2026 16:14:05 +0000
Message-ID: <493699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493699
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build Tree-sitter (v0.25.10 on unstable) with `webUISupport` enabled.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4sb4s5b1i2mk16fns3pv852clia93bb1-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-34941-2214075204/source/Cargo.lock and /nix/var/nix/builds/nix-34941-2214075204/tree-sitter-0.25.10-vendor>
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4sb4s5b1i2mk16fns3pv852clia93bb1-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-34941-2214075204/source/Cargo.lock and /nix/var/nix/builds/nix-34941-2214075204/tree-sitter-0.25.10-vendor>
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
   Compiling proc-macro2 v1.0.93
   Compiling unicode-ident v1.0.15
   Compiling libc v0.2.175
   Compiling shlex v1.3.0
   Compiling stable_deref_trait v1.2.0
   Compiling cfg-if v1.0.0
   Compiling pkg-config v0.3.31
   Compiling vcpkg v0.2.15
   Compiling serde v1.0.217
   Compiling writeable v0.5.5
   Compiling litemap v0.7.4
   Compiling memchr v2.7.4
   Compiling log v0.4.25
   Compiling icu_locid_transform_data v1.5.0
   Compiling icu_properties_data v1.5.0
   Compiling write16 v1.0.0
   Compiling equivalent v1.0.1
   Compiling glob v0.3.2
   Compiling rustls-pki-types v1.10.1
   Compiling smallvec v1.13.2
   Compiling hashbrown v0.15.2
   Compiling utf16_iter v1.0.5
   Compiling utf8_iter v1.0.4
   Compiling icu_normalizer_data v1.5.0
   Compiling prettyplease v0.2.29
   Compiling itoa v1.0.14
   Compiling untrusted v0.9.0
   Compiling bitflags v2.8.0
   Compiling utf8parse v0.2.2
   Compiling percent-encoding v2.3.1
   Compiling httparse v1.9.5
   Compiling anstyle-parse v0.2.6
   Compiling rustls v0.23.21
   Compiling clang-sys v1.8.1
   Compiling adler2 v2.0.0
   Compiling regex-syntax v0.8.5
   Compiling same-file v1.0.6
   Compiling serde_json v1.0.137
   Compiling minimal-lexical v0.2.1
   Compiling aho-corasick v1.1.3
   Compiling anstyle-query v1.1.2
   Compiling colorchoice v1.0.3
   Compiling fnv v1.0.7
   Compiling bytes v1.9.0
   Compiling anstyle v1.0.10
   Compiling is_terminal_polyfill v1.70.1
   Compiling anstream v0.6.18
   Compiling nom v7.1.3
   Compiling quote v1.0.38
   Compiling syn v2.0.96
   Compiling indexmap v2.7.1
   Compiling walkdir v2.5.0
   Compiling miniz_oxide v0.8.3
   Compiling form_urlencoded v1.2.1
   Compiling libloading v0.8.6
   Compiling http v1.2.0
   Compiling crc32fast v1.4.2
   Compiling strsim v0.11.1
   Compiling ryu v1.0.18
   Compiling jobserver v0.1.32
   Compiling getrandom v0.2.15
   Compiling fsevent-sys v4.1.0
   Compiling filetime v0.2.25
   Compiling bindgen v0.71.1
   Compiling heck v0.5.0
   Compiling cc v1.2.10
   Compiling either v1.13.0
   Compiling notify-types v2.0.0
   Compiling winnow v0.6.24
   Compiling anyhow v1.0.95
   Compiling base64 v0.22.1
   Compiling subtle v2.6.1
   Compiling clap_lex v0.7.4
   Compiling semver v1.0.25
   Compiling zeroize v1.8.1
   Compiling once_cell v1.20.2
   Compiling clap_builder v4.5.27
   Compiling ureq-proto v0.2.4
   Compiling itertools v0.13.0
   Compiling notify v8.0.0
   Compiling flate2 v1.0.35
   Compiling regex-automata v0.4.9
   Compiling cexpr v0.6.0
   Compiling libz-sys v1.1.21
   Compiling openssl-sys v0.9.104
   Compiling ring v0.17.13
   Compiling libssh2-sys v0.3.0
   Compiling libgit2-sys v0.18.0+1.9.0
   Compiling webpki-roots v0.26.7
   Compiling rustls-pemfile v2.2.0
   Compiling rustc-hash v2.1.0
   Compiling utf-8 v0.7.6
   Compiling file-id v0.2.2
   Compiling notify-debouncer-full v0.5.0
   Compiling indoc v2.0.5
   Compiling synstructure v0.13.1
   Compiling regex v1.11.1
   Compiling zerofrom-derive v0.1.5
   Compiling yoke-derive v0.7.5
   Compiling zerovec-derive v0.10.3
   Compiling displaydoc v0.2.5
   Compiling serde_derive v1.0.217
   Compiling icu_provider_macros v1.5.0
   Compiling rustls-webpki v0.102.8
   Compiling clap_derive v4.5.24
   Compiling zerofrom v0.1.5
   Compiling yoke v0.7.5
   Compiling zerovec v0.10.4
   Compiling tinystr v0.7.6
   Compiling icu_collections v1.5.0
   Compiling clap v4.5.27
   Compiling icu_locid v1.5.0
   Compiling icu_provider v1.5.0
   Compiling icu_locid_transform v1.5.0
   Compiling icu_properties v1.5.1
   Compiling serde_spanned v0.6.8
   Compiling toml_datetime v0.6.8
   Compiling toml_edit v0.22.22
   Compiling icu_normalizer v1.5.0
   Compiling ureq v3.0.0
   Compiling idna_adapter v1.2.0
   Compiling toml v0.8.19
   Compiling idna v1.0.3
   Compiling url v2.5.4
   Compiling git2 v0.20.0
   Compiling xtask v0.1.0 (/nix/var/nix/builds/nix-34941-2214075204/source/xtask)
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 2m 15s
     Running `target/debug/xtask build-wasm --debug`
emcc: warning: -sSUPPORT_BIG_ENDIAN is experimental, not all features are fully supported. [-Wexperimental]
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/pic/libGL-getprocaddr.a... (this will be cached in "/nix/var/nix/builds/nix-34941-2214075204>
system_libs:INFO: compiled 4 inputs in 2.13s
cache:INFO:  - ok
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/pic/libal.a... (this will be cached in "/nix/var/nix/builds/nix-34941-2214075204/source/.ems>
system_libs:INFO: compiled 1 inputs in 2.22s
cache:INFO:  - ok
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/pic/libhtml5.a... (this will be cached in "/nix/var/nix/builds/nix-34941-2214075204/source/.>
system_libs:INFO: compiled 5 inputs in 1.31s
cache:INFO:  - ok
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/pic/libstubs-debug.a... (this will be cached in "/nix/var/nix/builds/nix-34941-2214075204/so>
system_libs:INFO: compiled 2 inputs in 1.79s
cache:INFO:  - ok
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/pic/libnoexit.a... (this will be cached in "/nix/var/nix/builds/nix-34941-2214075204/source/>
system_libs:INFO: compiled 1 inputs in 1.45s
cache:INFO:  - ok
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/pic/libc-debug.a... (this will be cached in "/nix/var/nix/builds/nix-34941-2214075204/source>
system_libs:INFO: compiled 1047 inputs in 19.09s
cache:INFO:  - ok
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/pic/libdlmalloc-debug.a... (this will be cached in "/nix/var/nix/builds/nix-34941-2214075204>
system_libs:INFO: compiled 2 inputs in 3.10s
cache:INFO:  - ok
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/pic/libcompiler_rt.a... (this will be cached in "/nix/var/nix/builds/nix-34941-2214075204/so>
system_libs:INFO: compiled 183 inputs in 6.84s
cache:INFO:  - ok
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/pic/libc++-debug-noexcept.a... (this will be cached in "/nix/var/nix/builds/nix-34941-221407>
system_libs:INFO: compiled 56 inputs in 35.16s
cache:INFO:  - ok
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/pic/libc++abi-debug-noexcept.a... (this will be cached in "/nix/var/nix/builds/nix-34941-221>
system_libs:INFO: compiled 17 inputs in 13.14s
cache:INFO:  - ok
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/pic/libsockets.a... (this will be cached in "/nix/var/nix/builds/nix-34941-2214075204/source>
system_libs:INFO: compiled 27 inputs in 2.98s
cache:INFO:  - ok
llvm-dwarfdump: Unknown command line argument '-t'.  Try: '/nix/store/9karjvfazbsqlsd5q59j6xmbkvvb6cpd-emscripten-llvm-4.0.23/bin/llvm-dwarfdump --help'
llvm-dwarfdump: Did you mean '-o'?
llvm-dwarfdump: Unknown command line argument '-t'.  Try: '/nix/store/9karjvfazbsqlsd5q59j6xmbkvvb6cpd-emscripten-llvm-4.0.23/bin/llvm-dwarfdump --help'
llvm-dwarfdump: Did you mean '-o'?
llvm-dwarfdump: Unknown command line argument '-t'.  Try: '/nix/store/9karjvfazbsqlsd5q59j6xmbkvvb6cpd-emscripten-llvm-4.0.23/bin/llvm-dwarfdump --help'
llvm-dwarfdump: Did you mean '-o'?
emcc: error: '/nix/store/9karjvfazbsqlsd5q59j6xmbkvvb6cpd-emscripten-llvm-4.0.23/bin/llvm-dwarfdump -debug-info -debug-line lib/binding_web/lib/tree-sitter.wasm >
Failed to compile the Tree-sitter WASM library:
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/dgp9wmspgm6zhl66f0c81rvg3v7wwbsb-source`

### Notify maintainers

@Profpatsch @amaanq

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493699
