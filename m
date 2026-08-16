From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Sun, 16 Aug 2026 16:44:23 +0000
Message-ID: <553112.c5308516393@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5308516393
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553112 --package llvmPackages.bintools-unwrapped --package llvmPackages.compiler-rt --package llvmPackages.compiler-rt-no-libc --package llvmPackages.libllvm --package dust --package llvmPackages.tblgen --package llvmPackages.flang-unwrapped --package llvmPackages.clangNoCompilerRtWithLibc --package llvmPackages.flang-rt --package llvmPackages.libc --package llvmPackages.libcxxStdenv --package llvmPackages.libc-full --package llvmPackages.clangNoLibc --package llvmPackages.systemLibcxxClang --package llvmPackages.clangNoLibcNoRt --package llvmPackages.bintools --package llvmPackages.clangWithLibcAndBasicRt --package llvmPackages.llvm --package llvmPackages.bolt --package llvmPackages.openmp --package llvmPackages.libclang --package llvmPackages.mlir --package llvmPackages.clang-tools --package llvmPackages.clangNoLibcWithBasicRt --package llvmPackages.lldbPlugins.llef --package llvmPackages.clang --package llvmPackages.clangNoCompilerRt --package llvmPackages.clang-unwrapped --package llvmPackages.clangNoLibcxx --package llvmPackages.compiler-rt-libc --package llvmPackages.lld --package llvmPackages.libcxxClang --package llvmPackages.libcxx --package llvmPackages.libstdcxxClang --package llvmPackages.bintoolsNoLibc --package llvmPackages.lldb --package llvmPackages.libunwind --package llvmPackages.flang --package llvmPackages.clangWithLibcAndBasicRtAndLibcxx`
Commit: `bbd1098378d335ad2e8976a93a793ce7e57faafe`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- llvmPackages.libc

  :white_check_mark: 31 packages built:

- dust
- llvmPackages.bintools
- llvmPackages.bintools-unwrapped
- llvmPackages.bintoolsNoLibc
- llvmPackages.bolt
- llvmPackages.clang
- llvmPackages.clang-tools
- llvmPackages.clangNoCompilerRtWithLibc
- llvmPackages.clangNoLibc
- llvmPackages.clangNoLibcNoRt
- llvmPackages.clangNoLibcxx
- llvmPackages.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages.compiler-rt
- llvmPackages.compiler-rt-no-libc
- llvmPackages.flang
- llvmPackages.flang-rt
- llvmPackages.flang-unwrapped
- llvmPackages.libc-full
- llvmPackages.libclang
- llvmPackages.libcxx
- llvmPackages.libcxxClang
- llvmPackages.libcxxStdenv
- llvmPackages.libunwind
- llvmPackages.lld
- llvmPackages.lldb
- llvmPackages.lldbPlugins.llef
- llvmPackages.llvm
- llvmPackages.mlir
- llvmPackages.openmp
- llvmPackages.systemLibcxxClang
- llvmPackages.tblgen

---

llvmPackages.libc
<pre>[34/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_type_traits.cpp.o
[35/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_posix.cpp.o
[36/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_win.cpp.o
[37/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_posix.cpp.o
FAILED: [code=1] compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_posix.cpp.o
/nix/store/74m75zri1i80fl6khm2kbiq2ah75yp6b-clang-wrapper-21.1.8/bin/clang++ -DHAVE_RPC_XDR_H=0 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/libc-src-21.1.8/compiler-rt/lib/sanitizer_common/.. -fvisibility-inlines-hidden -Werror=date-time -Werror=unguarded-availability-new -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -Wimplicit-fallthrough -Wcovered-switch-default -Wno-noexcept-type -Wnon-virtual-dtor -Wdelete-non-virtual-dtor -Wsuggest-override -Wstring-conversion -Wmisleading-indentation -Wctad-maybe-unsupported -fdiagnostics-color -ffunction-sections -fdata-sections -Wall -Wno-unused-parameter -O3 -DNDEBUG -std=c++17 -m64 -fPIC -fno-builtin -fno-exceptions -fomit-frame-pointer -funwind-tables -fno-stack-protector -fno-sanitize=safe-stack -fvisibility=hidden -fno-lto -Wthread-safety -Wthread-safety-reference -Wthread-safety-beta -O3 -gline-tables-only -Wno-gnu -Wno-variadic-macros -Wno-c99-extensions -ftrivial-auto-var-init=pattern -nostdinc++ -Wno-format -fno-rtti -Wframe-larger-than=570 -Wglobal-constructors -MD -MT compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_posix.cpp.o -MF compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_posix.cpp.o.d -o compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_platform_limits_posix.cpp.o -c /build/libc-src-21.1.8/compiler-rt/lib/sanitizer_common/sanitizer_platform_limits_posix.cpp
/build/libc-src-21.1.8/compiler-rt/lib/sanitizer_common/sanitizer_platform_limits_posix.cpp:160:10: fatal error: &#x27;linux/scc.h&#x27; file not found
  160 | #include &lt;linux/scc.h&gt;
      |          ^~~~~~~~~~~~~
1 error generated.
[38/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_win_interception.cpp.o
[39/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_tls_get_addr.cpp.o
[40/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommonLibc.x86_64.dir/sanitizer_allocator_checks.cpp.o
[41/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_range.cpp.o
[42/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_termination.cpp.o
[43/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_suppressions.cpp.o
[44/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommonLibc.x86_64.dir/sanitizer_common_libcdep.cpp.o
[45/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_thread_arg_retval.cpp.o
[46/1823] Building CXX object compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_thread_registry.cpp.o
ninja: build stopped: subcommand failed.</pre>

Pre-existing `libc` failure: https://github.com/NixOS/nixpkgs/issues/553296
