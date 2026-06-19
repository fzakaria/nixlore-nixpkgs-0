From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.139.0 -> 0.141.0
Date: Fri, 19 Jun 2026 21:12:24 +0000
Message-ID: <532123.c4754737141@nixpkgs.nixlore.dev>
In-Reply-To: <532123@nixpkgs.nixlore.dev>
References: <532123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532123#issuecomment-4754737141
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532123`
Commit: `00b8fd1da9607df3e3c90fdb4ea2b1c3a371ec09`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- codex
- t3code

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- codex
- t3code

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- codex
- t3code

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- codex
- t3code

---

codex
<pre>   Compiling derive_more-impl v1.0.0
   Compiling rama-dns v0.3.0-alpha.4
   Compiling logos-derive v0.15.1
error: linking with `/nix/store/rp3shfv6zk8m02lf4xm5nbkiyb586pv4-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/rp3shfv6zk8m02lf4xm5nbkiyb586pv4-clang-wrapper-21.1.8/bin/cc&quot; &quot;-Wl,-exported_symbols_list&quot; &quot;-Wl,/nix/var/nix/builds/nix-76961-2863404620/source/codex-rs/target/release/deps/rustc2bx0hR/list&quot; &quot;/nix/var/nix/builds/nix-76961-2863404620/source/codex-rs/target/release/deps/rustc2bx0hR/symbols.o&quot; &quot;&lt;1 object files omitted&gt;&quot; &quot;/nix/var/nix/builds/nix-76961-2863404620/source/codex-rs/target/release/deps/rustc2bx0hR/rmeta.o&quot; &quot;&lt;1 object files omitted&gt;&quot; &quot;/nix/var/nix/builds/nix-76961-2863404620/source/codex-rs/target/release/deps/{liblogos_codegen-85da31ae2f6bc8ab,liblazy_static-f2693938c5f26688,libregex_syntax-f064e5ed9eab7469,libsyn-db119baf1faa4946,libfnv-0ebf4acc7b2f8574,libquote-e61324d781472627,libproc_macro2-3e51bec4c99b8620,libunicode_ident-f0426825ddac91d2,libbeef-cfce69422bf99edc}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-apple-darwin/lib/{libproc_macro-*,librustc_literal_escaper-*,libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-lSystem&quot; &quot;-lc&quot; &quot;-lm&quot; &quot;-arch&quot; &quot;x86_64&quot; &quot;-mmacosx-version-min=14.0.0&quot; &quot;-o&quot; &quot;/nix/var/nix/builds/nix-76961-2863404620/source/codex-rs/target/release/deps/liblogos_derive-b163b98b9727308f.dylib&quot; &quot;-Wl,-dead_strip&quot; &quot;-dynamiclib&quot; &quot;-nodefaultlibs&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: clang: error: invalid linker name in argument &#x27;-fuse-ld=/nix/store/xxc5pp831rkzfi4avhdza3misggvq4c6-lld-21.1.8/bin/ld64.lld&#x27;

error: could not compile `logos-derive` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: linking with `/nix/store/rp3shfv6zk8m02lf4xm5nbkiyb586pv4-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/rp3shfv6zk8m02lf4xm5nbkiyb586pv4-clang-wrapper-21.1.8/bin/cc&quot; &quot;-Wl,-exported_symbols_list&quot; &quot;-Wl,/nix/var/nix/builds/nix-76961-2863404620/source/codex-rs/target/release/deps/rustcj43Gdw/list&quot; &quot;/nix/var/nix/builds/nix-76961-2863404620/source/codex-rs/target/release/deps/rustcj43Gdw/symbols.o&quot; &quot;&lt;16 object files omitted&gt;&quot; &quot;/nix/var/nix/builds/nix-76961-2863404620/source/codex-rs/target/release/deps/rustcj43Gdw/rmeta.o&quot; &quot;&lt;1 object files omitted&gt;&quot; &quot;/nix/var/nix/builds/nix-76961-2863404620/source/codex-rs/target/release/deps/{libconvert_case-c89af10432c0794e,libunicode_segmentation-4bbe8f646b3b467e,libunicode_xid-fe84712905da1273,libsyn-db119baf1faa4946,libquote-e61324d781472627,libproc_macro2-3e51bec4c99b8620,libunicode_ident-f0426825ddac91d2}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-apple-darwin/lib/{libproc_macro-*,librustc_literal_escaper-*,libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-lSystem&quot; &quot;-lc&quot; &quot;-lm&quot; &quot;-arch&quot; &quot;x86_64&quot; &quot;-mmacosx-version-min=14.0.0&quot; &quot;-o&quot; &quot;/nix/var/nix/builds/nix-76961-2863404620/source/codex-rs/target/release/deps/libderive_more_impl-edaa9f748d65a5d9.dylib&quot; &quot;-Wl,-dead_strip&quot; &quot;-dynamiclib&quot; &quot;-nodefaultlibs&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: clang: error: invalid linker name in argument &#x27;-fuse-ld=/nix/store/xxc5pp831rkzfi4avhdza3misggvq4c6-lld-21.1.8/bin/ld64.lld&#x27;

error: could not compile `derive_more-impl` (lib) due to 1 previous error</pre>
