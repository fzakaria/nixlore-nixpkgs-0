From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_121: init at 0.2.121
Date: Thu, 14 May 2026 15:37:59 +0000
Message-ID: <519952.c4452190430@nixpkgs.nixlore.dev>
In-Reply-To: <519952@nixpkgs.nixlore.dev>
References: <519952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519952#issuecomment-4452190430
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519952`
Commit: [`4322b22aa2d753f638817fd4678a011f6fe187c5`](https://github.com/NixOS/nixpkgs/commit/4322b22aa2d753f638817fd4678a011f6fe187c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4322b22aa2d753f638817fd4678a011f6fe187c5..pull/519952/head))
Merge: [`e0127cc73b4cd6e31423ec62669b5c81a588ebfc`](https://github.com/NixOS/nixpkgs/commit/e0127cc73b4cd6e31423ec62669b5c81a588ebfc)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25858966361

---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

- dioxus-cli
- ente-desktop
- ente-web
- fluffychat-web
- fluffychat-web.pubcache
- graphite
- idmail
- lldap
- lldap-cli
- pagefind
- rauthy
- stalwart-webadmin
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tpsecore
- tuliprox
- wasm-bindgen-cli_0_2_100
- wasm-bindgen-cli_0_2_104
- wasm-bindgen-cli_0_2_105
- wasm-bindgen-cli_0_2_106
- wasm-bindgen-cli_0_2_108
- wasm-bindgen-cli_0_2_114
- wasm-bindgen-cli_0_2_117
- wasm-bindgen-cli_0_2_118
- wasm-bindgen-cli_0_2_121
- wasm-bindgen-cli_0_2_93
- wasm-bindgen-cli_0_2_95
- wasm-bindgen-cli_0_2_99
- yaak

---
### `aarch64-linux`

  :white_check_mark: 31 packages built:

- dioxus-cli
- ente-desktop
- ente-web
- fluffychat-web
- fluffychat-web.pubcache
- graphite
- idmail
- lldap
- lldap-cli
- pagefind
- rauthy
- stalwart-webadmin
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tpsecore
- tuliprox
- wasm-bindgen-cli_0_2_100
- wasm-bindgen-cli_0_2_104
- wasm-bindgen-cli_0_2_105
- wasm-bindgen-cli_0_2_106
- wasm-bindgen-cli_0_2_108
- wasm-bindgen-cli_0_2_114
- wasm-bindgen-cli_0_2_117
- wasm-bindgen-cli_0_2_118
- wasm-bindgen-cli_0_2_121
- wasm-bindgen-cli_0_2_93
- wasm-bindgen-cli_0_2_95
- wasm-bindgen-cli_0_2_99
- yaak

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- idmail
- stalwart-webadmin

  :white_check_mark: 22 packages built:

- dioxus-cli
- ente-web
- pagefind
- rauthy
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
- wasm-bindgen-cli_0_2_117
- wasm-bindgen-cli_0_2_118
- wasm-bindgen-cli_0_2_121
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
    Finished `release` profile [optimized] target(s) in 16m 31s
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
Validating consistency between /nix/build/nix-35023-217012190/source/Cargo.lock and /nix/build/nix-35023-217012190/webadmin-0.1.37-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
OpenSSL configuration error:
8809390656:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen(&#x27;/System/Library/OpenSSL//openssl.cnf&#x27;,&#x27;rb&#x27;)
8809390656:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
8809390656:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
2026-05-14T13:31:37.166107Z ERROR ❌ error
error from build pipeline

Caused by:
    hook call to sh returned a bad status
2026-05-14T13:31:37.168616Z ERROR error from build pipeline</pre>
