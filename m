From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rauthy: 0.34.3 -> 0.35.1
Date: Tue, 14 Apr 2026 18:05:26 +0000
Message-ID: <509512.c4246095496@nixpkgs.nixlore.dev>
In-Reply-To: <509512@nixpkgs.nixlore.dev>
References: <509512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509512#issuecomment-4246095496
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509512`
Commit: [`6460b401ddd945e55072c52a4d4425403840bb5a`](https://github.com/NixOS/nixpkgs/commit/6460b401ddd945e55072c52a4d4425403840bb5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6460b401ddd945e55072c52a4d4425403840bb5a..pull/509512/head))
Merge: [`77c3b4fc5e283228fac4298e004966370d1d29fd`](https://github.com/NixOS/nixpkgs/commit/77c3b4fc5e283228fac4298e004966370d1d29fd)

Logs: https://github.com/ungeskriptet/nixpkgs-review-gha/actions/runs/24403892970

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fluffychat-web
- fluffychat-web.pubcache

  :white_check_mark: 27 packages built:

- dioxus-cli
- ente-desktop
- ente-web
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
- wasm-bindgen-cli_0_2_115
- wasm-bindgen-cli_0_2_93
- wasm-bindgen-cli_0_2_95
- wasm-bindgen-cli_0_2_99
- yaak

---

Error logs: `x86_64-linux`

fluffychat-web
<pre>           &lt;asynchronous suspension&gt;
           #5      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #6      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:482:9)
           &lt;asynchronous suspension&gt;
           #7      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #8      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:422:5)
           &lt;asynchronous suspension&gt;
           #9      run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #10     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #11     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[        ] Running 1 shutdown hook
[   +1 ms] Shutdown hooks complete
[  +14 ms] exiting with code 1</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fluffychat-web
- fluffychat-web.pubcache

  :white_check_mark: 27 packages built:

- dioxus-cli
- ente-desktop
- ente-web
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
- wasm-bindgen-cli_0_2_115
- wasm-bindgen-cli_0_2_93
- wasm-bindgen-cli_0_2_95
- wasm-bindgen-cli_0_2_99
- yaak

---

Error logs: `aarch64-linux`

fluffychat-web
<pre>           &lt;asynchronous suspension&gt;
           #5      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #6      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:482:9)
           &lt;asynchronous suspension&gt;
           #7      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #8      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:422:5)
           &lt;asynchronous suspension&gt;
           #9      run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #10     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #11     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[   +2 ms] Running 1 shutdown hook
[        ] Shutdown hooks complete
[  +12 ms] exiting with code 1</pre>

---
### `x86_64-darwin` (sandbox = true)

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
<pre>321 +                             class=(&quot;!bg-blue-500&quot;, move || modal_waiting() || !errors.get().is_empty() )
    |

warning: `idmail` (lib) generated 3 warnings (run `cargo fix --lib -p idmail` to apply 3 suggestions)
    Finished `release` profile [optimized] target(s) in 34m 48s
    Tailwind failed
OpenSSL configuration error:
8727634432:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen(&#x27;/System/Library/OpenSSL//openssl.cnf&#x27;,&#x27;rb&#x27;)
8727634432:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
8727634432:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:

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
Validating consistency between /nix/build/nix-7019-3881620602/source/Cargo.lock and /nix/build/nix-7019-3881620602/webadmin-0.1.37-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
OpenSSL configuration error:
8727089664:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen(&#x27;/System/Library/OpenSSL//openssl.cnf&#x27;,&#x27;rb&#x27;)
8727089664:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
8727089664:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
2026-04-14T15:54:45.910537Z ERROR ❌ error
error from build pipeline

Caused by:
    hook call to sh returned a bad status
2026-04-14T15:54:45.911749Z ERROR error from build pipeline</pre>

---
### `aarch64-darwin` (sandbox = true)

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
    Finished `release` profile [optimized] target(s) in 13m 13s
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
Validating consistency between /nix/build/nix-4362-4165378427/source/Cargo.lock and /nix/build/nix-4362-4165378427/webadmin-0.1.37-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
OpenSSL configuration error:
8501420608:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen(&#x27;/System/Library/OpenSSL//openssl.cnf&#x27;,&#x27;rb&#x27;)
8501420608:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
8501420608:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
2026-04-14T14:59:47.555383Z ERROR ❌ error
error from build pipeline

Caused by:
    hook call to sh returned a bad status
2026-04-14T14:59:47.561169Z ERROR error from build pipeline</pre>
