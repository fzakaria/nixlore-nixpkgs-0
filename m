From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taplo: add shell completions
Date: Mon, 08 Sep 2025 05:49:03 +0000
Message-ID: <441089.c3264704734@nixpkgs.nixlore.dev>
In-Reply-To: <441089@nixpkgs.nixlore.dev>
References: <441089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441089#issuecomment-3264704734
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441089`
Commit: [`ff3e859ee6361650c3bc1673d783619895088b74`](https://github.com/NixOS/nixpkgs/commit/ff3e859ee6361650c3bc1673d783619895088b74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff3e859ee6361650c3bc1673d783619895088b74..pull/441089/head))
Merge: [`210f29f2d11d554d840c6554c9937466284655a8`](https://github.com/NixOS/nixpkgs/commit/210f29f2d11d554d840c6554c9937466284655a8)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/17540131144

---
### `x86_64-linux`

  :x: 1 package failed to build:

- servo

  :white_check_mark: 1 package built:

- taplo

---

Error logs: `x86_64-linux`

servo
<pre>    |
68  |         pub(crate) fn $task_source(&amp;$self) -&gt; TaskSource&lt;&#x27;_&gt; {
    |                                                         ++++

warning: hiding a lifetime that&#x27;s elided elsewhere is confusing
  --&gt; components/script/xpath/context.rs:63:45
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter {
   |                                             ^^^^^     --------------- the same lifetime is hidden here
   |                                             |
   |                                             the lifetime is elided here
   |
   = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `&#x27;_` for type paths
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter&lt;&#x27;_&gt; {
   |                                                                      ++++

warning: `script` (lib) generated 100 warnings
error: could not compile `script` (lib) due to 1 previous error; 100 warnings emitted</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- servo

  :white_check_mark: 1 package built:

- taplo

---

Error logs: `aarch64-linux`

servo
<pre>    |
68  |         pub(crate) fn $task_source(&amp;$self) -&gt; TaskSource&lt;&#x27;_&gt; {
    |                                                         ++++

warning: hiding a lifetime that&#x27;s elided elsewhere is confusing
  --&gt; components/script/xpath/context.rs:63:45
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter {
   |                                             ^^^^^     --------------- the same lifetime is hidden here
   |                                             |
   |                                             the lifetime is elided here
   |
   = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `&#x27;_` for type paths
   |
63 |     pub(crate) fn subcontext_iter_for_nodes(&amp;self) -&gt; EvalNodesetIter&lt;&#x27;_&gt; {
   |                                                                      ++++

warning: `script` (lib) generated 100 warnings
error: could not compile `script` (lib) due to 1 previous error; 100 warnings emitted</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- servo
- taplo

---

Error logs: `x86_64-darwin`

taplo
<pre>
test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook

thread &#x27;main&#x27; panicked at /nix/build/nix-build-taplo-0.10.0.drv-13610-2518955374/taplo-0.10.0-vendor/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;main&#x27; panicked at /nix/build/nix-build-taplo-0.10.0.drv-13610-2518955374/taplo-0.10.0-vendor/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;main&#x27; panicked at /nix/build/nix-build-taplo-0.10.0.drv-13610-2518955374/taplo-0.10.0-vendor/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/d6vanq5qx4461x1ns1i4z671zfx2j49p-taplo-0.10.0/share/bash-completion/completions/taplo.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- servo
- taplo

---

Error logs: `aarch64-darwin`

taplo
<pre>
test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook

thread &#x27;main&#x27; panicked at /nix/build/nix-build-taplo-0.10.0.drv-7151-2486599952/taplo-0.10.0-vendor/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;main&#x27; panicked at /nix/build/nix-build-taplo-0.10.0.drv-7151-2486599952/taplo-0.10.0-vendor/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;main&#x27; panicked at /nix/build/nix-build-taplo-0.10.0.drv-7151-2486599952/taplo-0.10.0-vendor/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/gq8jq9n3i4vxhnvk0yg05z4rf17i2y79-taplo-0.10.0/share/bash-completion/completions/taplo.bash&#x27; does not exist or has zero size</pre>
