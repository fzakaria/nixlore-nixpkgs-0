From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.94.1 -> 1.95.0
Date: Thu, 16 Apr 2026 23:21:46 +0000
Message-ID: <510674.c4264074652@nixpkgs.nixlore.dev>
In-Reply-To: <510674@nixpkgs.nixlore.dev>
References: <510674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510674#issuecomment-4264074652
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built fd on aarch64-linux, aarch64-darwin.

Build fails on x86_64-darwin.
```
rustc-x86_64-darwin>    Compiling tikv-jemalloc-sys v0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7
rustc-x86_64-darwin>    Compiling rustc_driver v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_driver)
rustc-x86_64-darwin>    Compiling tracing-tree v0.3.1
rustc-x86_64-darwin>    Compiling rustc_transmute v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_transmute)
rustc-x86_64-darwin>    Compiling rustc_infer v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_infer)
rustc-x86_64-darwin>    Compiling rustc_expand v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_expand)
rustc-x86_64-darwin>    Compiling rustc_incremental v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_incremental)
rustc-x86_64-darwin>    Compiling rustc_mir_dataflow v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_mir_dataflow)
rustc-x86_64-darwin>    Compiling rustc_trait_selection v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_trait_selection)
rustc-x86_64-darwin>    Compiling rustc_metadata v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_metadata)
rustc-x86_64-darwin>    Compiling rustc_symbol_mangling v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_symbol_mangling)
rustc-x86_64-darwin>    Compiling rustc_pattern_analysis v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_pattern_analysis)
rustc-x86_64-darwin>    Compiling rustc_ast_lowering v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_ast_lowering)
rustc-x86_64-darwin>    Compiling rustc_resolve v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_resolve)
rustc-x86_64-darwin>    Compiling rustc_lint v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_lint)
rustc-x86_64-darwin>    Compiling rustc_ty_utils v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_ty_utils)
rustc-x86_64-darwin>    Compiling rustc_privacy v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_privacy)
rustc-x86_64-darwin>    Compiling rustc_hir_analysis v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_hir_analysis)
rustc-x86_64-darwin>    Compiling rustc_sanitizers v0.0.0 (/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/compiler/rustc_sanitizers)
rustc-x86_64-darwin> warning: tikv-jemalloc-sys@0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7: Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
rustc-x86_64-darwin> error: failed to run custom build command for `tikv-jemalloc-sys v0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7`
rustc-x86_64-darwin>
rustc-x86_64-darwin> Caused by:
rustc-x86_64-darwin>   process didn't exit successfully: `/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/release/build/tikv-jemalloc-sys-eb33ca882ffec42e/build-script-build` (exit status: 101)
rustc-x86_64-darwin>   --- stdout
rustc-x86_64-darwin>   TARGET=x86_64-apple-darwin
rustc-x86_64-darwin>   HOST=x86_64-apple-darwin
rustc-x86_64-darwin>   NUM_JOBS=10
rustc-x86_64-darwin>   OUT_DIR="/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out"
rustc-x86_64-darwin>   BUILD_DIR="/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/build"
rustc-x86_64-darwin>   SRC_DIR="/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/vendor/tikv-jemalloc-sys-0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7"
rustc-x86_64-darwin>   cargo:rustc-cfg=prefixed
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=X86_64_APPLE_DARWIN_JEMALLOC_OVERRIDE
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=JEMALLOC_OVERRIDE
rustc-x86_64-darwin>   OPT_LEVEL = Some(3)
rustc-x86_64-darwin>   OUT_DIR = Some(/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out)
rustc-x86_64-darwin>   TARGET = Some(x86_64-apple-darwin)
rustc-x86_64-darwin>   HOST = Some(x86_64-apple-darwin)
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CC_x86_64-apple-darwin
rustc-x86_64-darwin>   CC_x86_64-apple-darwin = None
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CC_x86_64_apple_darwin
rustc-x86_64-darwin>   CC_x86_64_apple_darwin = Some(/nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/clang)
rustc-x86_64-darwin>   RUSTC_WRAPPER = Some(/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/bootstrap/debug/rustc)
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
rustc-x86_64-darwin>   CRATE_CC_NO_DEFAULTS = None
rustc-x86_64-darwin>   DEBUG = Some(false)
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=MACOSX_DEPLOYMENT_TARGET
rustc-x86_64-darwin>   MACOSX_DEPLOYMENT_TARGET = Some(14.0)
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CFLAGS
rustc-x86_64-darwin>   CFLAGS = None
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=HOST_CFLAGS
rustc-x86_64-darwin>   HOST_CFLAGS = None
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CFLAGS_x86_64_apple_darwin
rustc-x86_64-darwin>   CFLAGS_x86_64_apple_darwin = Some(-fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860)
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CC_SHELL_ESCAPED_FLAGS
rustc-x86_64-darwin>   CC_SHELL_ESCAPED_FLAGS = None
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CFLAGS_x86_64-apple-darwin
rustc-x86_64-darwin>   CFLAGS_x86_64-apple-darwin = None
rustc-x86_64-darwin>   CARGO_ENCODED_RUSTFLAGS = Some(--cfg=windows_raw_dylib-Csymbol-mangling-version=v0-Zannotate-moves-Zunstable-options--check-cfg=cfg(bootstrap)-Zmacro-backtrace-Csplit-debuginfo=unpacked-Ctarget-feature=-crt-static-Cforce-frame-pointers=true-Zosx-rpath-install-name-Clink-args=-Wl,-rpath,@loader_path/../lib-Zon-broken-pipe=kill-Ccodegen-units=10)
rustc-x86_64-darwin>   OUT_DIR = Some(/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out)
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
rustc-x86_64-darwin>   CRATE_CC_NO_DEFAULTS = None
rustc-x86_64-darwin>   TARGET = Some(x86_64-apple-darwin)
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=MACOSX_DEPLOYMENT_TARGET
rustc-x86_64-darwin>   MACOSX_DEPLOYMENT_TARGET = Some(14.0)
rustc-x86_64-darwin>   HOST = Some(x86_64-apple-darwin)
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CFLAGS
rustc-x86_64-darwin>   CFLAGS = None
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=HOST_CFLAGS
rustc-x86_64-darwin>   HOST_CFLAGS = None
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CFLAGS_x86_64_apple_darwin
rustc-x86_64-darwin>   CFLAGS_x86_64_apple_darwin = Some(-fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860)
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CC_SHELL_ESCAPED_FLAGS
rustc-x86_64-darwin>   CC_SHELL_ESCAPED_FLAGS = None
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=CFLAGS_x86_64-apple-darwin
rustc-x86_64-darwin>   CFLAGS_x86_64-apple-darwin = None
rustc-x86_64-darwin>   cargo:warning=Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
rustc-x86_64-darwin>   CC="/nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/clang"
rustc-x86_64-darwin>   CFLAGS="-O3 -ffunction-sections -fdata-sections -fPIC -m64 --target=x86_64-apple-macosx -mmacosx-version-min=14.0 -fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860"
rustc-x86_64-darwin>   JEMALLOC_REPO_DIR="jemalloc"
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=X86_64_APPLE_DARWIN_JEMALLOC_SYS_WITH_MALLOC_CONF
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=JEMALLOC_SYS_WITH_MALLOC_CONF
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=X86_64_APPLE_DARWIN_JEMALLOC_SYS_WITH_LG_PAGE
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=JEMALLOC_SYS_WITH_LG_PAGE
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=X86_64_APPLE_DARWIN_JEMALLOC_SYS_WITH_LG_HUGEPAGE
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=JEMALLOC_SYS_WITH_LG_HUGEPAGE
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=X86_64_APPLE_DARWIN_JEMALLOC_SYS_WITH_LG_QUANTUM
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=JEMALLOC_SYS_WITH_LG_QUANTUM
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=X86_64_APPLE_DARWIN_JEMALLOC_SYS_WITH_LG_VADDR
rustc-x86_64-darwin>   cargo:rerun-if-env-changed=JEMALLOC_SYS_WITH_LG_VADDR
rustc-x86_64-darwin>   --with-lg-vaddr=48
rustc-x86_64-darwin>   --with-jemalloc-prefix=_rjem_
rustc-x86_64-darwin>   CARGO_FEATURE_STATS not set
rustc-x86_64-darwin>   running: cd "/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/build" && CC="/nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/clang" CFLAGS="-O3 -ffunction-sections -fdata-sections -fPIC -m64 --target=x86_64-apple-macosx -mmacosx-version-min=14.0 -fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860" CPPFLAGS="-O3 -ffunction-sections -fdata-sections -fPIC -m64 --target=x86_64-apple-macosx -mmacosx-version-min=14.0 -fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860" LDFLAGS="-O3 -ffunction-sections -fdata-sections -fPIC -m64 --target=x86_64-apple-macosx -mmacosx-version-min=14.0 -fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860" "sh" "/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/build/configure" "--with-version=5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7" "--disable-cxx" "--enable-doc=no" "--enable-shared=no" "--with-lg-vaddr=48" "--with-jemalloc-prefix=_rjem_" "--with-private-namespace=_rjem_" "--disable-stats" "--host=x86_64-apple-darwin" "--build=x86_64-apple-darwin" "--prefix=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out"
rustc-x86_64-darwin>   checking for xsltproc... false
rustc-x86_64-darwin>   checking for x86_64-apple-darwin-gcc... /nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/clang
rustc-x86_64-darwin>   checking whether the C compiler works... yes
rustc-x86_64-darwin>   checking for C compiler default output file name... a.out
rustc-x86_64-darwin>   checking for suffix of executables...
rustc-x86_64-darwin>   checking whether we are cross compiling... no
rustc-x86_64-darwin>   checking for suffix of object files... o
rustc-x86_64-darwin>   checking whether we are using the GNU C compiler... yes
rustc-x86_64-darwin>   checking whether /nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/clang accepts -g... yes
rustc-x86_64-darwin>   checking for /nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/clang option to accept ISO C89... none needed
rustc-x86_64-darwin>   checking whether compiler is cray... no
rustc-x86_64-darwin>   checking whether compiler supports -std=gnu11... yes
rustc-x86_64-darwin>   checking whether compiler supports -Werror=unknown-warning-option... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wall... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wextra... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wshorten-64-to-32... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wsign-compare... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wundef... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wno-format-zero-length... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wpointer-arith... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wno-missing-braces... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wno-missing-field-initializers... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wno-missing-attributes... no
rustc-x86_64-darwin>   checking whether compiler supports -pipe... yes
rustc-x86_64-darwin>   checking whether compiler supports -g3... yes
rustc-x86_64-darwin>   checking how to run the C preprocessor... /nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/clang -E
rustc-x86_64-darwin>   checking for grep that handles long lines and -e... /nix/store/wrqbf7x33xml20d3sbqvh7lzvp520vj9-gnugrep-3.12/bin/grep
rustc-x86_64-darwin>   checking for egrep... /nix/store/wrqbf7x33xml20d3sbqvh7lzvp520vj9-gnugrep-3.12/bin/grep -E
rustc-x86_64-darwin>   checking for ANSI C header files... yes
rustc-x86_64-darwin>   checking for sys/types.h... yes
rustc-x86_64-darwin>   checking for sys/stat.h... yes
rustc-x86_64-darwin>   checking for stdlib.h... yes
rustc-x86_64-darwin>   checking for string.h... yes
rustc-x86_64-darwin>   checking for memory.h... yes
rustc-x86_64-darwin>   checking for strings.h... yes
rustc-x86_64-darwin>   checking for inttypes.h... yes
rustc-x86_64-darwin>   checking for stdint.h... yes
rustc-x86_64-darwin>   checking for unistd.h... yes
rustc-x86_64-darwin>   checking whether byte ordering is bigendian... no
rustc-x86_64-darwin>   checking size of void *... 8
rustc-x86_64-darwin>   checking size of int... 4
rustc-x86_64-darwin>   checking size of long... 8
rustc-x86_64-darwin>   checking size of long long... 8
rustc-x86_64-darwin>   checking size of intmax_t... 8
rustc-x86_64-darwin>   checking build system type... x86_64-apple-darwin
rustc-x86_64-darwin>   checking host system type... x86_64-apple-darwin
rustc-x86_64-darwin>   checking whether pause instruction is compilable... yes
rustc-x86_64-darwin>   checking for x86_64-apple-darwin-ar... ar
rustc-x86_64-darwin>   checking for x86_64-apple-darwin-nm... nm
rustc-x86_64-darwin>   checking for gawk... gawk
rustc-x86_64-darwin>   checking malloc.h usability... no
rustc-x86_64-darwin>   checking malloc.h presence... no
rustc-x86_64-darwin>   checking for malloc.h... no
rustc-x86_64-darwin>   checking for library containing log... none required
rustc-x86_64-darwin>   checking whether __attribute__ syntax is compilable... yes
rustc-x86_64-darwin>   checking whether compiler supports -Werror... yes
rustc-x86_64-darwin>   checking whether compiler supports -herror_on_warning... no
rustc-x86_64-darwin>   checking whether tls_model attribute is compilable... yes
rustc-x86_64-darwin>   checking whether compiler supports -Werror... yes
rustc-x86_64-darwin>   checking whether compiler supports -herror_on_warning... no
rustc-x86_64-darwin>   checking whether alloc_size attribute is compilable... yes
rustc-x86_64-darwin>   checking whether compiler supports -Werror... yes
rustc-x86_64-darwin>   checking whether compiler supports -herror_on_warning... no
rustc-x86_64-darwin>   checking whether format(gnu_printf, ...) attribute is compilable... no
rustc-x86_64-darwin>   checking whether compiler supports -Werror... yes
rustc-x86_64-darwin>   checking whether compiler supports -herror_on_warning... no
rustc-x86_64-darwin>   checking whether format(printf, ...) attribute is compilable... yes
rustc-x86_64-darwin>   checking whether compiler supports -Werror... yes
rustc-x86_64-darwin>   checking whether compiler supports -herror_on_warning... no
rustc-x86_64-darwin>   checking whether format(printf, ...) attribute is compilable... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wimplicit-fallthrough... yes
rustc-x86_64-darwin>   checking whether fallthrough attribute is compilable... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wimplicit-fallthrough... yes
rustc-x86_64-darwin>   checking whether compiler supports -Wimplicit-fallthrough... yes
rustc-x86_64-darwin>   checking whether compiler supports -Werror... yes
rustc-x86_64-darwin>   checking whether compiler supports -herror_on_warning... no
rustc-x86_64-darwin>   checking whether cold attribute is compilable... yes
rustc-x86_64-darwin>   checking whether vm_make_tag is compilable... yes
rustc-x86_64-darwin>   checking for a BSD-compatible install... /nix/store/33dari5qaqpza7z0yhyzrjg85xmclg8c-coreutils-9.10/bin/install -c
rustc-x86_64-darwin>   checking for x86_64-apple-darwin-ranlib... ranlib
rustc-x86_64-darwin>   checking for ld... /nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/ld
rustc-x86_64-darwin>   checking for autoconf... false
rustc-x86_64-darwin>   checking for memalign... no
rustc-x86_64-darwin>   checking for valloc... yes
rustc-x86_64-darwin>   checking for malloc_size... yes
rustc-x86_64-darwin>   checking whether compiler supports -O3... yes
rustc-x86_64-darwin>   checking whether compiler supports -O3... yes
rustc-x86_64-darwin>   checking whether compiler supports -funroll-loops... yes
rustc-x86_64-darwin>   checking configured backtracing method... N/A
rustc-x86_64-darwin>   checking for sbrk... yes
rustc-x86_64-darwin>   Disabling dss allocation because sbrk is deprecated
rustc-x86_64-darwin>   checking whether utrace(2) is compilable... no
rustc-x86_64-darwin>   checking whether utrace(2) with label is compilable... no
rustc-x86_64-darwin>   checking whether a program using __builtin_unreachable is compilable... yes
rustc-x86_64-darwin>   checking whether a program using __builtin_ffsl is compilable... yes
rustc-x86_64-darwin>   checking whether a program using __builtin_popcountl is compilable... yes
rustc-x86_64-darwin>   checking LG_PAGE... 12
rustc-x86_64-darwin>   checking pthread.h usability... yes
rustc-x86_64-darwin>   checking pthread.h presence... yes
rustc-x86_64-darwin>   checking for pthread.h... yes
rustc-x86_64-darwin>   checking for pthread_create in -lpthread... yes
rustc-x86_64-darwin>   checking dlfcn.h usability... yes
rustc-x86_64-darwin>   checking dlfcn.h presence... yes
rustc-x86_64-darwin>   checking for dlfcn.h... yes
rustc-x86_64-darwin>   checking for dlsym... yes
rustc-x86_64-darwin>   checking whether pthread_atfork(3) is compilable... yes
rustc-x86_64-darwin>   checking whether pthread_setname_np(3) is compilable... no
rustc-x86_64-darwin>   checking whether pthread_getname_np(3) is compilable... yes
rustc-x86_64-darwin>   checking whether pthread_get_name_np(3) is compilable... no
rustc-x86_64-darwin>   checking for library containing clock_gettime... none required
rustc-x86_64-darwin>   checking whether clock_gettime(CLOCK_MONOTONIC_COARSE, ...) is compilable... no
rustc-x86_64-darwin>   checking whether clock_gettime(CLOCK_MONOTONIC, ...) is compilable... no
rustc-x86_64-darwin>   checking whether mach_absolute_time() is compilable... yes
rustc-x86_64-darwin>   checking whether clock_gettime(CLOCK_REALTIME, ...) is compilable... yes
rustc-x86_64-darwin>   checking whether compiler supports -Werror... yes
rustc-x86_64-darwin>   checking whether syscall(2) is compilable... no
rustc-x86_64-darwin>   checking for secure_getenv... no
rustc-x86_64-darwin>   checking for sched_getcpu... no
rustc-x86_64-darwin>   checking for sched_setaffinity... no
rustc-x86_64-darwin>   checking for issetugid... yes
rustc-x86_64-darwin>   checking for _malloc_thread_cleanup... no
rustc-x86_64-darwin>   checking for _pthread_mutex_init_calloc_cb... no
rustc-x86_64-darwin>   checking for memcntl... no
rustc-x86_64-darwin>   checking whether C11 atomics is compilable... yes
rustc-x86_64-darwin>   checking whether GCC __atomic atomics is compilable... yes
rustc-x86_64-darwin>   checking whether GCC 8-bit __atomic atomics is compilable... yes
rustc-x86_64-darwin>   checking whether GCC __sync atomics is compilable... yes
rustc-x86_64-darwin>   checking whether GCC 8-bit __sync atomics is compilable... yes
rustc-x86_64-darwin>   checking whether Darwin OSAtomic*() is compilable... yes
rustc-x86_64-darwin>   checking whether madvise(2) is compilable... yes
rustc-x86_64-darwin>   checking whether madvise(..., MADV_FREE) is compilable... yes
rustc-x86_64-darwin>   checking whether madvise(..., MADV_DONTNEED) is compilable... yes
rustc-x86_64-darwin>   checking whether madvise(..., MADV_DO[NT]DUMP) is compilable... no
rustc-x86_64-darwin>   checking whether madvise(..., MADV_[NO]HUGEPAGE) is compilable... no
rustc-x86_64-darwin>   checking whether madvise(..., MADV_[NO]CORE) is compilable... no
rustc-x86_64-darwin>   checking whether mprotect(2) is compilable... yes
rustc-x86_64-darwin>   checking for __builtin_clz... yes
rustc-x86_64-darwin>   checking whether Darwin os_unfair_lock_*() is compilable... yes
rustc-x86_64-darwin>   checking whether pthreads adaptive mutexes is compilable... no
rustc-x86_64-darwin>   checking whether compiler supports -D_GNU_SOURCE... yes
rustc-x86_64-darwin>   checking whether compiler supports -Werror... yes
rustc-x86_64-darwin>   checking whether compiler supports -herror_on_warning... no
rustc-x86_64-darwin>   checking whether strerror_r returns char with gnu source is compilable... no
rustc-x86_64-darwin>   checking whether strerror_r header only is compilable... yes
rustc-x86_64-darwin>   checking for stdbool.h that conforms to C99... yes
rustc-x86_64-darwin>   checking for _Bool... yes
rustc-x86_64-darwin>   configure: creating ./config.status
rustc-x86_64-darwin>   config.status: creating Makefile
rustc-x86_64-darwin>   config.status: creating jemalloc.pc
rustc-x86_64-darwin>   config.status: creating doc/html.xsl
rustc-x86_64-darwin>   config.status: creating doc/manpages.xsl
rustc-x86_64-darwin>   config.status: creating doc/jemalloc.xml
rustc-x86_64-darwin>   config.status: creating include/jemalloc/jemalloc_macros.h
rustc-x86_64-darwin>   config.status: creating include/jemalloc/jemalloc_protos.h
rustc-x86_64-darwin>   config.status: creating include/jemalloc/jemalloc_typedefs.h
rustc-x86_64-darwin>   config.status: creating include/jemalloc/internal/jemalloc_preamble.h
rustc-x86_64-darwin>   config.status: creating test/test.sh
rustc-x86_64-darwin>   config.status: creating test/include/test/jemalloc_test.h
rustc-x86_64-darwin>   config.status: creating config.stamp
rustc-x86_64-darwin>   config.status: creating bin/jemalloc-config
rustc-x86_64-darwin>   config.status: creating bin/jemalloc.sh
rustc-x86_64-darwin>   config.status: creating bin/jeprof
rustc-x86_64-darwin>   config.status: creating include/jemalloc/jemalloc_defs.h
rustc-x86_64-darwin>   config.status: creating include/jemalloc/internal/jemalloc_internal_defs.h
rustc-x86_64-darwin>   config.status: creating test/include/test/jemalloc_test_defs.h
rustc-x86_64-darwin>   config.status: executing include/jemalloc/internal/public_symbols.txt commands
rustc-x86_64-darwin>   config.status: executing include/jemalloc/internal/private_symbols.awk commands
rustc-x86_64-darwin>   config.status: executing include/jemalloc/internal/private_symbols_jet.awk commands
rustc-x86_64-darwin>   config.status: executing include/jemalloc/internal/public_namespace.h commands
rustc-x86_64-darwin>   config.status: executing include/jemalloc/internal/public_unnamespace.h commands
rustc-x86_64-darwin>   config.status: executing include/jemalloc/jemalloc_protos_jet.h commands
rustc-x86_64-darwin>   config.status: executing include/jemalloc/jemalloc_rename.h commands
rustc-x86_64-darwin>   config.status: executing include/jemalloc/jemalloc_mangle.h commands
rustc-x86_64-darwin>   config.status: executing include/jemalloc/jemalloc_mangle_jet.h commands
rustc-x86_64-darwin>   config.status: executing include/jemalloc/jemalloc.h commands
rustc-x86_64-darwin>   ===============================================================================
rustc-x86_64-darwin>   jemalloc version   : 5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7
rustc-x86_64-darwin>   library revision   : 2
rustc-x86_64-darwin>
rustc-x86_64-darwin>   CONFIG             : --with-version=5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7 --disable-cxx --enable-doc=no --enable-shared=no --with-lg-vaddr=48 --with-jemalloc-prefix=_rjem_ --with-private-namespace=_rjem_ --disable-stats --host=x86_64-apple-darwin --build=x86_64-apple-darwin --prefix=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out build_alias=x86_64-apple-darwin host_alias=x86_64-apple-darwin CC=/nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/clang 'CFLAGS=-O3 -ffunction-sections -fdata-sections -fPIC -m64 --target=x86_64-apple-macosx -mmacosx-version-min=14.0 -fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860' 'LDFLAGS=-O3 -ffunction-sections -fdata-sections -fPIC -m64 --target=x86_64-apple-macosx -mmacosx-version-min=14.0 -fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860' 'CPPFLAGS=-O3 -ffunction-sections -fdata-sections -fPIC -m64 --target=x86_64-apple-macosx -mmacosx-version-min=14.0 -fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860' CXX=clang++
rustc-x86_64-darwin>   CC                 : /nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/clang
rustc-x86_64-darwin>   CONFIGURE_CFLAGS   : -std=gnu11 -Werror=unknown-warning-option -Wall -Wextra -Wshorten-64-to-32 -Wsign-compare -Wundef -Wno-format-zero-length -Wpointer-arith -Wno-missing-braces -Wno-missing-field-initializers -pipe -g3 -Wimplicit-fallthrough -O3 -funroll-loops
rustc-x86_64-darwin>   SPECIFIED_CFLAGS   : -O3 -ffunction-sections -fdata-sections -fPIC -m64 --target=x86_64-apple-macosx -mmacosx-version-min=14.0 -fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860
rustc-x86_64-darwin>   EXTRA_CFLAGS       :
rustc-x86_64-darwin>   CPPFLAGS           : -O3 -ffunction-sections -fdata-sections -fPIC -m64 --target=x86_64-apple-macosx -mmacosx-version-min=14.0 -fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860 -D_REENTRANT
rustc-x86_64-darwin>   CXX                : clang++
rustc-x86_64-darwin>   CONFIGURE_CXXFLAGS : -Wimplicit-fallthrough -O3
rustc-x86_64-darwin>   SPECIFIED_CXXFLAGS :
rustc-x86_64-darwin>   EXTRA_CXXFLAGS     :
rustc-x86_64-darwin>   LDFLAGS            : -O3 -ffunction-sections -fdata-sections -fPIC -m64 --target=x86_64-apple-macosx -mmacosx-version-min=14.0 -fdebug-prefix-map=/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src=/rustc/59807616e1fa2540724bfbac14d7976d7e4a3860
rustc-x86_64-darwin>   EXTRA_LDFLAGS      :
rustc-x86_64-darwin>   DSO_LDFLAGS        : -shared -Wl,-install_name,$(LIBDIR)/$(@F)
rustc-x86_64-darwin>   LIBS               : -pthread
rustc-x86_64-darwin>   RPATH_EXTRA        :
rustc-x86_64-darwin>
rustc-x86_64-darwin>   XSLTPROC           : false
rustc-x86_64-darwin>   XSLROOT            :
rustc-x86_64-darwin>
rustc-x86_64-darwin>   PREFIX             : /nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out
rustc-x86_64-darwin>   BINDIR             : /nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/bin
rustc-x86_64-darwin>   DATADIR            : /nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/share
rustc-x86_64-darwin>   INCLUDEDIR         : /nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/include
rustc-x86_64-darwin>   LIBDIR             : /nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/lib
rustc-x86_64-darwin>   MANDIR             : /nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/share/man
rustc-x86_64-darwin>
rustc-x86_64-darwin>   srcroot            :
rustc-x86_64-darwin>   abs_srcroot        : /nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/build/
rustc-x86_64-darwin>   objroot            :
rustc-x86_64-darwin>   abs_objroot        : /nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/build/
rustc-x86_64-darwin>
rustc-x86_64-darwin>   JEMALLOC_PREFIX    : _rjem_
rustc-x86_64-darwin>   JEMALLOC_PRIVATE_NAMESPACE
rustc-x86_64-darwin>                      : _rjem_je_
rustc-x86_64-darwin>   install_suffix     :
rustc-x86_64-darwin>   malloc_conf        :
rustc-x86_64-darwin>   documentation      : 0
rustc-x86_64-darwin>   shared libs        : 0
rustc-x86_64-darwin>   static libs        : 1
rustc-x86_64-darwin>   autogen            : 0
rustc-x86_64-darwin>   debug              : 0
rustc-x86_64-darwin>   stats              : 0
rustc-x86_64-darwin>   experimental_smallocx : 0
rustc-x86_64-darwin>   prof               : 0
rustc-x86_64-darwin>   prof-libunwind     : 0
rustc-x86_64-darwin>   prof-libgcc        : 0
rustc-x86_64-darwin>   prof-gcc           : 0
rustc-x86_64-darwin>   fill               : 1
rustc-x86_64-darwin>   utrace             : 0
rustc-x86_64-darwin>   xmalloc            : 0
rustc-x86_64-darwin>   log                : 0
rustc-x86_64-darwin>   lazy_lock          : 0
rustc-x86_64-darwin>   cache-oblivious    : 1
rustc-x86_64-darwin>   cxx                : 0
rustc-x86_64-darwin>   ===============================================================================
rustc-x86_64-darwin>   running: cd "/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/build" && MAKEFLAGS=" -j10 --jobserver-auth=fifo:/nix/var/nix/builds/nix-42255-977099090/GMfifo42814 -- SHELL=/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash -j --jobserver-fds=fifo:/nix/var/nix/builds/nix-42255-977099090/GMfifo42814 --jobserver-auth=fifo:/nix/var/nix/builds/nix-42255-977099090/GMfifo42814" "make"
rustc-x86_64-darwin>   make[1]: Entering directory '/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/build'
rustc-x86_64-darwin>   make[1]: Leaving directory '/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/build'
rustc-x86_64-darwin>
rustc-x86_64-darwin>   --- stderr
rustc-x86_64-darwin>   make[1]: *** No rule to make target '-j'.  Stop.
rustc-x86_64-darwin>
rustc-x86_64-darwin>   thread 'main' (210986) panicked at /rust/deps/tikv-jemalloc-sys-0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7/build.rs:411:9:
rustc-x86_64-darwin>   command did not execute successfully: cd "/nix/var/nix/builds/nix-42255-977099090/rustc-1.95.0-src/build/x86_64-apple-darwin/stage1-rustc/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-d8effd6915d6642f/out/build" && MAKEFLAGS=" -j10 --jobserver-auth=fifo:/nix/var/nix/builds/nix-42255-977099090/GMfifo42814 -- SHELL=/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash -j --jobserver-fds=fifo:/nix/var/nix/builds/nix-42255-977099090/GMfifo42814 --jobserver-auth=fifo:/nix/var/nix/builds/nix-42255-977099090/GMfifo42814" "make"
rustc-x86_64-darwin>   expected success, got: exit status: 2
rustc-x86_64-darwin>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
rustc-x86_64-darwin> warning: build failed, waiting for other jobs to finish...
rustc-x86_64-darwin> Build completed unsuccessfully in 0:09:23
rustc-x86_64-darwin> make: *** [Makefile:19: all] Error 1
error: Cannot build '/nix/store/hm0s0rw8ka2s24i5ws4948br7a248ysf-rustc-1.95.0.drv'.
```
