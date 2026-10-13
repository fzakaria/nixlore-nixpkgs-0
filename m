From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] gleam: 1.18.1-> 1.19.2
Date: Tue, 13 Oct 2026 19:04:35 +0000
Message-ID: <573704.c6153035825@nixpkgs.nixlore.dev>
In-Reply-To: <573704@nixpkgs.nixlore.dev>
References: <573704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573704#issuecomment-6153035825
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/hwricdysc6n0pzgh5kbv2179r9nflzxk-rustc-1.98.1.drv' failed with exit code 2;
       last 25 log lines:
       > warning: build failed, waiting for other jobs to finish...
       > error: linking with `/nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/bin/clang` failed: exit status: 134
       >   |
       >   = note:  "/nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/bin/clang" "/nix/var/nix/b/49sbfs3308lg77dmmq9bjffw39/rustc-1.98.1-src/build/aarch64-apple-darwin/stage1-rustc/release/build/proc-macro2/a52433967a2b1462/out/rustc1Svu5R/symbols.o" "<2 object files omitted>" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-o" "/nix/var/nix/b/49sbfs3308lg77dmmq9bjffw39/rustc-1.98.1-src/build/aarch64-apple-darwin/stage1-rustc/release/build/proc-macro2/a52433967a2b1462/out/build_script_build" "-Wl,-dead_strip" "-nodefaultlibs"
       >   = note: some arguments are omitted. use `--verbose` to show all linker arguments
       >   = note: dyld[69296]: Symbol not found: _LLVMInitializeLanaiAsmParser
       >             Referenced from: <648F3D53-A39F-3098-A890-6C99996D46A3> /nix/store/qi3a6l96mgcxfnh7rgkpqk0bbjg8jgm7-clang-21.1.8/bin/clang-21
       >             Expected in:     <0F89E82C-529D-3087-9823-44BC6AF488C4> /nix/store/9y574jpg36fr7f66rfi3klfhvzfyjjks-rustc-bootstrap-1.98.1/lib/libLLVM.dylib
       >           /nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/bin/clang: line 277: 69296 Abort trap: 6              /nix/store/qi3a6l96mgcxfnh7rgkpqk0bbjg8jgm7-clang-21.1.8/bin/clang "@$responseFile"
       >
       >
       > error: could not compile `proc-macro2` (build script) due to 1 previous error
       > error: linking with `/nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/bin/clang` failed: exit status: 134
       >   |
       >   = note:  "/nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/bin/clang" "/nix/var/nix/b/49sbfs3308lg77dmmq9bjffw39/rustc-1.98.1-src/build/aarch64-apple-darwin/stage1-rustc/release/build/libc/eac45ddc4536a63d/out/rustcNQ21WU/symbols.o" "<3 object files omitted>" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-o" "/nix/var/nix/b/49sbfs3308lg77dmmq9bjffw39/rustc-1.98.1-src/build/aarch64-apple-darwin/stage1-rustc/release/build/libc/eac45ddc4536a63d/out/build_script_build" "-Wl,-dead_strip" "-nodefaultlibs"
       >   = note: some arguments are omitted. use `--verbose` to show all linker arguments
       >   = note: dyld[69304]: Symbol not found: _LLVMInitializeLanaiAsmParser
       >             Referenced from: <648F3D53-A39F-3098-A890-6C99996D46A3> /nix/store/qi3a6l96mgcxfnh7rgkpqk0bbjg8jgm7-clang-21.1.8/bin/clang-21
       >             Expected in:     <0F89E82C-529D-3087-9823-44BC6AF488C4> /nix/store/9y574jpg36fr7f66rfi3klfhvzfyjjks-rustc-bootstrap-1.98.1/lib/libLLVM.dylib
       >           /nix/store/ih16kjj55va0p2l8g35j1kdqzi7x7i5p-clang-wrapper-21.1.8/bin/clang: line 277: 69304 Abort trap: 6              /nix/store/qi3a6l96mgcxfnh7rgkpqk0bbjg8jgm7-clang-21.1.8/bin/clang "@$responseFile"
       >
       >
       > error: could not compile `libc` (build script) due to 1 previous error
       > Build completed unsuccessfully in 0:00:38
       > make: *** [Makefile:19: all] Error 1
       For full logs, run:
        nix log /nix/store/hwricdysc6n0pzgh5kbv2179r9nflzxk-rustc-1.98.1.drv
error: 1 dependencies of derivation '/nix/store/1h1wlyswvjkzfsrdypycy27mjck7wfaz-rustc-wrapper-1.98.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aq14kgqgv6sp8a6k9w1lg1kqnlqmh9ij-cargo-1.98.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p0hfr49cmqav8ip4a68kk14g5rwv3kw7-auditable-cargo-1.98.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fgxhpgh9qvaab7la2h2anqz9zfwsyjnf-gleam-1.19.2-vendor.drv' failed to build
error: 4 dependencies of derivation '/nix/store/xsl7h72i034al90pf9h4f1cdh8kphqif-gleam-1.19.2.drv' failed to build
```
