From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.137.0 -> 0.139.0
Date: Tue, 09 Jun 2026 10:13:41 +0000
Message-ID: <529828.c4658733877@nixpkgs.nixlore.dev>
In-Reply-To: <529828@nixpkgs.nixlore.dev>
References: <529828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529828#issuecomment-4658733877
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529828`
Commit: `aa1fe7d814670410ab1882459a247d4b5caa3958`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- codex
- t3code

---

codex
<pre>  = note: clang: error: invalid linker name in argument &#x27;-fuse-ld=lld&#x27;

error: could not compile `serde_core` (build script) due to 1 previous error
error: linking with `/nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/cc&quot; &quot;/nix/var/nix/builds/nix-87777-1350118814/source/codex-rs/target/release/build/proc-macro2-fb6951a2ba23d9cb/rustc8Hc2M8/symbols.o&quot; &quot;&lt;3 object files omitted&gt;&quot; &quot;&lt;sysroot&gt;/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-lSystem&quot; &quot;-lc&quot; &quot;-lm&quot; &quot;-arch&quot; &quot;arm64&quot; &quot;-mmacosx-version-min=14.0.0&quot; &quot;-o&quot; &quot;/nix/var/nix/builds/nix-87777-1350118814/source/codex-rs/target/release/build/proc-macro2-fb6951a2ba23d9cb/build_script_build-fb6951a2ba23d9cb&quot; &quot;-Wl,-dead_strip&quot; &quot;-nodefaultlibs&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: clang: error: invalid linker name in argument &#x27;-fuse-ld=lld&#x27;

error: could not compile `proc-macro2` (build script) due to 1 previous error
error: linking with `/nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/cc&quot; &quot;/nix/var/nix/builds/nix-87777-1350118814/source/codex-rs/target/release/build/libc-545b554a40272cca/rustcvFPAqL/symbols.o&quot; &quot;&lt;4 object files omitted&gt;&quot; &quot;&lt;sysroot&gt;/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-lSystem&quot; &quot;-lc&quot; &quot;-lm&quot; &quot;-arch&quot; &quot;arm64&quot; &quot;-mmacosx-version-min=14.0.0&quot; &quot;-o&quot; &quot;/nix/var/nix/builds/nix-87777-1350118814/source/codex-rs/target/release/build/libc-545b554a40272cca/build_script_build-545b554a40272cca&quot; &quot;-Wl,-dead_strip&quot; &quot;-nodefaultlibs&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: clang: error: invalid linker name in argument &#x27;-fuse-ld=lld&#x27;

error: could not compile `libc` (build script) due to 1 previous error</pre>
