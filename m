From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 125 -> 126
Date: Mon, 09 Mar 2026 14:25:40 +0000
Message-ID: <494399.c4024169144@nixpkgs.nixlore.dev>
In-Reply-To: <494399@nixpkgs.nixlore.dev>
References: <494399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494399#issuecomment-4024169144
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494399`
Commit: [`b958384f3dac47fa6e65f1cfd8bab16b6537b26c`](https://github.com/NixOS/nixpkgs/commit/b958384f3dac47fa6e65f1cfd8bab16b6537b26c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b958384f3dac47fa6e65f1cfd8bab16b6537b26c..pull/494399/head))
Merge: [`a543b21ba21a66e2fba54d808c59a45d34cdf609`](https://github.com/NixOS/nixpkgs/commit/a543b21ba21a66e2fba54d808c59a45d34cdf609)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/22848308380

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- idmail
- stalwart-webadmin

  :white_check_mark: 25 packages built:

- binaryen
- emscripten
- ente-web
- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- faust2sndfile
- go-away
- ocamlPackages.wasm_of_ocaml-compiler (ocamlPackages_latest.wasm_of_ocaml-compiler)
- pagefind
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- python314Packages.rerun-sdk
- python314Packages.rerun-sdk.dist
- rerun
- rerun.dev
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tinygo
- tuliprox
- vlang

---

Error logs: `aarch64-darwin`

idmail
<pre>    Finished `release` profile [optimized] target(s) in 8m 10s
       Cargo finished cargo build --package=idmail --lib --target-dir=/nix/build/nix-4165-1741397732/source/target/front --target=wasm32-unknown-unknown --no-default-features --features=hydrate --release
       Front generating JS/WASM with wasm-bindgen
[swc_ecma_transforms_optimization] tree-shaker; pass=0
[swc_ecma_transforms_optimization] tree-shaker; pass=0
    Finished generating JS/WASM for front in 29.245029125s
    Tailwind failed
OpenSSL configuration error:
8403722816:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen(&#x27;/System/Library/OpenSSL//openssl.cnf&#x27;,&#x27;rb&#x27;)
8403722816:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
8403722816:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:

Error:
   0: Failed to build idmail

Location:
   /nix/var/nix/builds/nix-12168-1845882029/source/src/command/build.rs:23

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.</pre>

stalwart-webadmin
<pre>Finished npmConfigHook
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-4165-1741397751/source/Cargo.lock and /nix/build/nix-4165-1741397751/webadmin-0.1.37-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
OpenSSL configuration error:
8403722816:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen(&#x27;/System/Library/OpenSSL//openssl.cnf&#x27;,&#x27;rb&#x27;)
8403722816:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
8403722816:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
2026-03-09T12:23:04.311773Z ERROR ❌ error
error from build pipeline

Caused by:
    hook call to sh returned a bad status
2026-03-09T12:23:04.316095Z ERROR error from build pipeline</pre>
