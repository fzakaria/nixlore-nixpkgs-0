From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] gleam: 1.18.1-> 1.19.2
Date: Tue, 13 Oct 2026 18:08:15 +0000
Message-ID: <573704.c6152022937@nixpkgs.nixlore.dev>
In-Reply-To: <573704@nixpkgs.nixlore.dev>
References: <573704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573704#issuecomment-6152022937
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573704`
Commit: `beb6bc569cc9793df04c61cfab9af63edf071dc2`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- gleam

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- gleam

---

gleam
<pre>   Compiling gleam v1.19.2 (/build/source/gleam-bin)
   Compiling wasm-bindgen-macro v0.2.127
   Compiling src-span v1.0.0 (/build/source/src-span)
   Compiling erlang-generation v1.0.0 (/build/source/erlang-generation)
   Compiling js-sys v0.3.104
   Compiling console_error_panic_hook v0.1.7
   Compiling tracing-wasm v0.2.1
   Compiling gleam-core v1.19.2 (/build/source/compiler-core)
error[E0658]: use of unstable library feature `result_option_map_or_default`
  --&gt; compiler-core/src/config.rs:82:30
   |
82 | ...                   .map_or_default(|suggestion| format!(&quot;\n\nHint: {suggestion}&quot;))
   |                        ^^^^^^^^^^^^^^
   |
   = note: see issue #138099 &lt;https://github.com/rust-lang/rust/issues/138099&gt; for more information

   Compiling serde-wasm-bindgen v0.6.5
For more information about this error, try `rustc --explain E0658`.
error: could not compile `gleam-core` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---

gleam
<pre>   Compiling fslock v0.2.1
   Compiling hostname v0.4.2
   Compiling zip v8.6.0
   Compiling opener v0.8.5
   Compiling test-project-compiler v1.19.2 (/nix/var/nix/builds/nix-7362-3405617230/source/test-project-compiler)
   Compiling gleam v1.19.2 (/nix/var/nix/builds/nix-7362-3405617230/source/gleam-bin)
error[E0658]: use of unstable library feature `result_option_map_or_default`
  --&gt; compiler-core/src/config.rs:82:30
   |
82 | ...                   .map_or_default(|suggestion| format!(&quot;\n\nHint: {suggestion}&quot;))
   |                        ^^^^^^^^^^^^^^
   |
   = note: see issue #138099 &lt;https://github.com/rust-lang/rust/issues/138099&gt; for more information

   Compiling js-sys v0.3.104
   Compiling console_error_panic_hook v0.1.7
   Compiling tracing-wasm v0.2.1
For more information about this error, try `rustc --explain E0658`.
error: could not compile `gleam-core` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
