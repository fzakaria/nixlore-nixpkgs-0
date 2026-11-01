From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.26.0 -> 1.26.2
Date: Sun, 01 Nov 2026 19:10:15 +0000
Message-ID: <581649.c6562560066@nixpkgs.nixlore.dev>
In-Reply-To: <581649@nixpkgs.nixlore.dev>
References: <581649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581649#issuecomment-6562560066
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581649 --tests`
Commit: `8e103c103a2ff5d7011a1073392b18b77ed1b5b4`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- cargo-binstall

---
### `aarch64-linux`

  ✅ 1 package built:

- cargo-binstall

---
### `aarch64-darwin`

  ✅ 1 package built:

- cargo-binstall

---

cargo-binstall
<pre>   Compiling icu_segmenter v2.4.0
   Compiling ownable-macro v0.6.3
   Compiling phf v0.11.3
   Compiling prefix-trie v0.8.4
   Compiling gix-pathspec v0.22.1
   Compiling strum_macros v0.28.0
   Compiling darling_macro v0.24.1
   Compiling h3 v0.0.8
   Compiling gix-url v0.40.1
   Compiling maybe-owned v0.3.4
   Compiling cargo-platform v0.3.3
   Compiling async-trait v0.1.92
   Compiling adler32furious v0.1.1
   Compiling strum v0.28.0
   Compiling data-encoding v2.11.1
error: intrinsic signature mismatch for `llvm.x86.avx512.vpdpbusd.256`: expected signature `&lt;8 x i32&gt; (&lt;8 x i32&gt;, &lt;8 x i32&gt;, &lt;8 x i32&gt;)`, found `&lt;8 x i32&gt; (&lt;8 x i32&gt;, &lt;32 x i8&gt;, &lt;32 x i8&gt;)`
 --&gt; /rustc/b940084d7eb6a299eb4bfeb8e34901bc051e7ac4/library/core/src/../../stdarch/crates/core_arch/src/x86/avx512vnni.rs:894:4

error: could not compile `adler32furious` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
