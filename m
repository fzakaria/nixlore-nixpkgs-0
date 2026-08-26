From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Wed, 26 Aug 2026 08:12:54 +0000
Message-ID: <553112.c5422488969@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5422488969
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc on nixos/nixpkgs @ `commit d6db07b8696d434549ad4ca49afecff677e9a70c (HEAD -> staging, origin/staging)` `Tue Aug 25 18:09:42 2026 +0000`:
```
rustc> error: linking with `/nix/store/ca7ff0xymnz9cgbxnl89h8vn8ynrqz7r-clang-wrapper-21.1.8/bin/clang` failed: exit status: 134
rustc>   |
rustc>   = note:  "/nix/store/ca7ff0xymnz9cgbxnl89h8vn8ynrqz7r-clang-wrapper-21.1.8/bin/clang" "/nix/var/nix/builds/nix-88909-1307995506/rustc-1.98.0-src/build/aarch64-apple-darwin/stage1-rustc/release/build/proc-macro2/413786e66d1ec588/out/rustcjOoZDG/symbols.o" "<2 object files omitted>" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-o" "/nix/var/nix/builds/nix-88909-1307995506/rustc-1.98.0-src/build/aarch64-apple-darwin/stage1-rustc/release/build/proc-macro2/413786e66d1ec588/out/build_script_build" "-Wl,-dead_strip" "-nodefaultlibs"
rustc>   = note: some arguments are omitted. use `--verbose` to show all linker arguments
rustc>   = note: dyld[52931]: Symbol not found: _LLVMInitializeLanaiAsmParser
rustc>             Referenced from: <DDCC2FD8-CE6D-37C9-8E2F-00D0F129AEC7> /nix/store/mvdzqb86jzhl4jbc5szc1ii5749bnmb6-clang-21.1.8/bin/clang-21
rustc>             Expected in:     <13E0A81C-A9D5-36EE-96BF-3BBF78BF808D> /nix/store/ynribfr6c1q2yf2x9wsnmz2qj9w8gxl4-rustc-bootstrap-1.98.0/lib/libLLVM.dylib
rustc>           /nix/store/ca7ff0xymnz9cgbxnl89h8vn8ynrqz7r-clang-wrapper-21.1.8/bin/clang: line 287: 52931 Abort trap: 6              /nix/store/mvdzqb86jzhl4jbc5szc1ii5749bnmb6-clang-21.1.8/bin/clang "@$responseFile"
```
