From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rauthy: 0.34.3 -> 0.35.1
Date: Fri, 17 Apr 2026 09:18:44 +0000
Message-ID: <509512.c4266778079@nixpkgs.nixlore.dev>
In-Reply-To: <509512@nixpkgs.nixlore.dev>
References: <509512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509512#issuecomment-4266778079
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509512`
Commit: [`6460b401ddd945e55072c52a4d4425403840bb5a`](https://github.com/NixOS/nixpkgs/commit/6460b401ddd945e55072c52a4d4425403840bb5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6460b401ddd945e55072c52a4d4425403840bb5a..pull/509512/head))
Merge: [`e2171afc90be2c168cdc3c04fd141cbb7d30abe0`](https://github.com/NixOS/nixpkgs/commit/e2171afc90be2c168cdc3c04fd141cbb7d30abe0)

Logs: https://github.com/ungeskriptet/nixpkgs-review-gha/actions/runs/24550364288

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- idmail
- stalwart-webadmin

  :white_check_mark: 19 packages built:

- dioxus-cli
- ente-web
- pagefind
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tuliprox
- wasm-bindgen-cli_0_2_100
- wasm-bindgen-cli_0_2_104
- wasm-bindgen-cli_0_2_105
- wasm-bindgen-cli_0_2_106
- wasm-bindgen-cli_0_2_108
- wasm-bindgen-cli_0_2_114
- wasm-bindgen-cli_0_2_115
- wasm-bindgen-cli_0_2_93
- wasm-bindgen-cli_0_2_95
- wasm-bindgen-cli_0_2_99
- yaak

---

Error logs: `x86_64-darwin`

idmail
<pre>321 | ...                   class=(&quot;!bg-blue-500&quot;, move || (modal_waiting() || !errors.get().is_empty()))
    |                                                      ^                                           ^
    |
help: remove these parentheses
    |
321 -                             class=(&quot;!bg-blue-500&quot;, move || (modal_waiting() || !errors.get().is_empty()))
321 +                             class=(&quot;!bg-blue-500&quot;, move || modal_waiting() || !errors.get().is_empty() )
    |

warning: `idmail` (lib) generated 3 warnings (run `cargo fix --lib -p idmail` to apply 3 suggestions)
    Finished `release` profile [optimized] target(s) in 33m 53s
       Cargo finished cargo build --package=idmail --bin=idmail --no-default-features --features=ssr --release
Error:
   0: Failed to build idmail

Location:
   src/command/build.rs:25

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.</pre>

stalwart-webadmin
<pre>rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-14018-678357803/source/Cargo.lock and /nix/build/nix-14018-678357803/webadmin-0.1.37-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
OpenSSL configuration error:
8649089536:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen(&#x27;/System/Library/OpenSSL//openssl.cnf&#x27;,&#x27;rb&#x27;)
8649089536:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
8649089536:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
2026-04-17T07:38:17.238564Z ERROR ❌ error
error from build pipeline

Caused by:
    hook call to sh returned a bad status
2026-04-17T07:38:17.239690Z ERROR error from build pipeline</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- idmail
- stalwart-webadmin

  :white_check_mark: 19 packages built:

- dioxus-cli
- ente-web
- pagefind
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tuliprox
- wasm-bindgen-cli_0_2_100
- wasm-bindgen-cli_0_2_104
- wasm-bindgen-cli_0_2_105
- wasm-bindgen-cli_0_2_106
- wasm-bindgen-cli_0_2_108
- wasm-bindgen-cli_0_2_114
- wasm-bindgen-cli_0_2_115
- wasm-bindgen-cli_0_2_93
- wasm-bindgen-cli_0_2_95
- wasm-bindgen-cli_0_2_99
- yaak

---

Error logs: `aarch64-darwin`

idmail
<pre>321 | ...                   class=(&quot;!bg-blue-500&quot;, move || (modal_waiting() || !errors.get().is_empty()))
    |                                                      ^                                           ^
    |
help: remove these parentheses
    |
321 -                             class=(&quot;!bg-blue-500&quot;, move || (modal_waiting() || !errors.get().is_empty()))
321 +                             class=(&quot;!bg-blue-500&quot;, move || modal_waiting() || !errors.get().is_empty() )
    |

warning: `idmail` (lib) generated 3 warnings (run `cargo fix --lib -p idmail` to apply 3 suggestions)
    Finished `release` profile [optimized] target(s) in 14m 12s
       Cargo finished cargo build --package=idmail --bin=idmail --no-default-features --features=ssr --release
Error:
   0: Failed to build idmail

Location:
   src/command/build.rs:25

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.</pre>

stalwart-webadmin
<pre>Finished npmConfigHook
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-2707-1451617383/source/Cargo.lock and /nix/build/nix-2707-1451617383/webadmin-0.1.37-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
OpenSSL configuration error:
8619713088:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen(&#x27;/System/Library/OpenSSL//openssl.cnf&#x27;,&#x27;rb&#x27;)
8619713088:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
8619713088:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
2026-04-17T06:50:28.745910Z ERROR ❌ error
error from build pipeline

Caused by:
    hook call to sh returned a bad status
2026-04-17T06:50:28.751513Z ERROR error from build pipeline</pre>
