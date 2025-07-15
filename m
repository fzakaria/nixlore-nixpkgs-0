From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.difftastic
Date: Tue, 15 Jul 2025 09:41:20 +0000
Message-ID: <425367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425367
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```bash
env NIX_PATH=nixpkgs=channel:nixpkgs-unstable nix-build -A pkgsStatic.difftastic '<nixpkgs>'
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```
error: linking with `/nix/store/bhczwy3i1ywp19s62w2cc3qpm284dx02-x86_64-unknown-linux-musl-gcc-wrapper-14.3.0/bin/x86_64-unknown-linux-musl-cc` failed: exit status: 1
  |
  = note:  "/nix/store/bhczwy3i1ywp19s62w2cc3qpm284dx02-x86_64-unknown-linux-musl-gcc-wrapper-14.3.0/bin/x86_64-unknown-linux-musl-cc" "-m64" "<sysroot>/lib/rustlib/x86_64-unknown-linux-musl/lib/self-contained/rcrt1.o" "<sysroot>/lib/rustlib/x86_64-unknown-linux-musl/lib/self-contained/crti.o" "<sysroot>/lib/rustlib/x86_64-unknown-linux-musl/lib/self-contained/crtbeginS.o" "/build/rustc7FYbAq/symbols.o" "<470 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "-Wl,--whole-archive" "-ltree-sitter-hack-cpp" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-ada" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-hack" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-clojure" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-elm" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-hare" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-kotlin" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-cmake" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-hcl-cpp" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-commonlisp" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-dart" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-devicetree" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-elisp" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-elvish" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-scheme" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-scss" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-gleam" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-hcl" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-latex" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-janet-simple" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-newick" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-sfapex" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-solidity" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-smali" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-sql-cpp" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-r-cpp" "-Wl,--no-whole-archive" "-lstdc++" "-Wl,--whole-archive" "-ltree-sitter-vhdl" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-perl" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-zig" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-racket" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-qmljs" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-sql" "-Wl,--no-whole-archive" "-Wl,--whole-archive" "-ltree-sitter-r" "-Wl,--no-whole-archive" "/build/rustc7FYbAq/{libtree_sitter_verilog-d5479bc0c37fbf2f.rlib,libtree_sitter_yaml-c74e43cafe0f3db7.rlib,libtree_sitter_xml-fda6262ec7257527.rlib,libtree_sitter_toml_ng-d3c998d06612fd0b.rlib,libtree_sitter_swift-1055850a67ef611a.rlib,libtree_sitter_scala-f94507aef48f6d6e.rlib,libtree_sitter_rust-c63d80fc001abb5c.rlib,libtree_sitter_ruby-5801fe39416e00e3.rlib,libtree_sitter_typescript-9cdd7b6ed21488b7.rlib,libtree_sitter_python-93ac99d2d9923ed0.rlib,libtree_sitter_php-b1c7fade82f294eb.rlib,libtree_sitter_pascal-c44565b0c49147b6.rlib,libtree_sitter_ocaml-f244d73217d34abb.rlib,libtree_sitter_objc-150b1696d8005165.rlib,libtree_sitter_nix-cb82be13457f66d0.rlib,libtree_sitter_make-6b296ed5fd11877f.rlib,libtree_sitter_lua-a2179b95f2ee7c3c.rlib,libtree_sitter_julia-8e47843319b79c91.rlib,libtree_sitter_json-0bb305492fa98ec3.rlib,libtree_sitter_javascript-49d58d00cc557e11.rlib,libtree_sitter_java-c726fe1557345f68.rlib,libtree_sitter_html-74cbd91f596af7fd.rlib,libtree_sitter_haskell-8cc29fda0140fe3f.rlib,libtree_sitter_go-5dea3c0c2df824ba.rlib,libtree_sitter_fsharp-49798260258a4617.rlib,libtree_sitter_erlang-38e1fc256b63a2f9.rlib,libtree_sitter_elixir-53f8c65e7d68e164.rlib,libtree_sitter_css-f84f3ddbb7122e5a.rlib,libtree_sitter_c_sharp-d8331f36494b0575.rlib,libtree_sitter_cpp-85dcbd8dcec38e31.rlib,libtree_sitter_c-6cc629fe7fc5ba83.rlib,libtree_sitter_bash-8c7330d144ad7012.rlib,libtikv_jemalloc_sys-817c30d9de48566e.rlib,libtree_sitter-b30e7aa5a6bede96.rlib}.rlib" "-lunwind" "-lc" "<sysroot>/lib/rustlib/x86_64-unknown-linux-musl/lib/{libcompiler_builtins-*}.rlib" "-L" "/build/rustc7FYbAq/raw-dylibs" "-Wl,-Bdynamic" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-nostartfiles" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/difftastic-c95978945f9d9aa0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tikv-jemalloc-sys-11d3c3d4884b17cd/out/build/lib" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-632e73030460a941/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-bash-97a53f56297a9e2a/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-c-72d7378e55816de2/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-c-sharp-ea2fa58c7e770bfe/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-cpp-88515cc1182e47e7/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-css-7dff3a6c0a4109cd/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-elixir-aac390644f7023a0/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-erlang-9d192e9cf766091c/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-fsharp-8444ea38074541a5/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-go-c25848c32006eb17/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-haskell-9f0f03885fcb7bca/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-html-af7b0c2a47fe4876/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-java-b02c441364126d65/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-javascript-a97f118bd5f7550b/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-json-8d88d2f4c858ad91/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-julia-158d4f1933bc83e2/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-lua-f52fdc9ee741b281/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-make-5a321e4d73357e80/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-nix-e4a596dff5338fb8/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-objc-928342b41df35936/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-ocaml-3767de0cd2ec65c6/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-pascal-b9c067f379de61d7/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-php-3b64791bf6d187b3/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-python-fab291eca7b89aac/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-ruby-c5153a6772c92e43/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-rust-06ec596fbeee7548/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-scala-061d2b6b801d2062/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-swift-e06e795310b5847d/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-toml-ng-4082798f344f0582/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-typescript-80ee62fe9ac4b0f6/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-verilog-9dcc073d39a01dc2/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-xml-424940dfe1037b53/out" "-L" "/build/source/target/x86_64-unknown-linux-musl/release/build/tree-sitter-yaml-31a93851cd2f0757/out" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-musl/lib/self-contained" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-musl/lib" "-o" "/build/source/target/x86_64-unknown-linux-musl/release/deps/difft-c5e77358f5f6a0bd" "-Wl,--gc-sections" "-static-pie" "-Wl,-z,relro,-z,now" "-Wl,-O1" "-nodefaultlibs" "/build/source/target/x86_64-unknown-linux-musl/release/deps/difft_audit_data.o" "-Wl,--undefined=AUDITABLE_VERSION_INFO" "<sysroot>/lib/rustlib/x86_64-unknown-linux-musl/lib/self-contained/crtendS.o" "<sysroot>/lib/rustlib/x86_64-unknown-linux-musl/lib/self-contained/crtn.o"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fllsa7g2n0zbyy1fqlad6s01pa0q4ff6-x86_64-unknown-linux-musl-gcc-14.3.0-lib/x86_64-unknown-linux-musl/lib/libstdc++.a(eh_personality.o): relocation R_X86_64_32S against `.rodata._ZL28read_encoded_value_with_basehmPKhPm' can not be used when making a PIE object; recompile with -fPIE
          /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
          collect2: error: ld returned 1 exit status
          

error: could not compile `difftastic` (bin "difft") due to 1 previous error
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4-200.fc42.x86_64, Fedora Linux, 42 (Workstation Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/home/menkeh/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@ethancedwards8 @figsoda @matthiasbeyer @defelo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425367
