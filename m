From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter341: init at 3.41.0-0.1.pre
Date: Sat, 24 Jan 2026 10:25:23 +0000
Message-ID: <480864.c3794421275@nixpkgs.nixlore.dev>
In-Reply-To: <480864@nixpkgs.nixlore.dev>
References: <480864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480864#issuecomment-3794421275
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> flutter-engine-debug-unopt> [7330/7572] CXX obj/flutter/shell/platform/embedder/embedder_as_internal_library.embedder.o
> flutter-engine-debug-unopt> Warning: supplying the --target aarch64-linux-gnu != aarch64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/shell/platform/embedder/embedder.cc:9:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/iostream:45:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/ios:223:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/__locale:16:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/__memory/shared_count.h:14:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/typeinfo:68:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/cstdint:149:
> flutter-engine-debug-unopt> /nix/store/dgvmwxdllvwmfaxjjz9iwbczmkcwpw22-flutter-engine-toolchain-b267090e310ab697b55c84373da954674f653b37/include/stdint.h:95:11: warning: '__INT64_C' macro redefined [-Wmacro-redefined]
> flutter-engine-debug-unopt>    95 | #  define __INT64_C(c)  c ## L
> flutter-engine-debug-unopt>       |           ^
> flutter-engine-debug-unopt> <built-in>:282:9: note: previous definition is here
> flutter-engine-debug-unopt>   282 | #define __INT64_C(c) c##L
> flutter-engine-debug-unopt>       |         ^
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/shell/platform/embedder/embedder.cc:9:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/iostream:45:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/ios:223:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/__locale:16:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/__memory/shared_count.h:14:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/typeinfo:68:
> flutter-engine-debug-unopt> In file included from ../../../../../build/flutter-engine-source-b267090e310ab697b55c84373da954674f653b37-aarch64-linux-aarch64-linux/src/flutter/third_party/libcxx/include/cstdint:149:
> flutter-engine-debug-unopt> /nix/store/dgvmwxdllvwmfaxjjz9iwbczmkcwpw22-flutter-engine-toolchain-b267090e310ab697b55c84373da954674f653b37/include/stdint.h:96:11: warning: '__UINT64_C' macro redefined [-Wmacro-redefined]
> flutter-engine-debug-unopt>    96 | #  define __UINT64_C(c) c ## UL
> flutter-engine-debug-unopt>       |           ^
> flutter-engine-debug-unopt> <built-in>:316:9: note: previous definition is here
> flutter-engine-debug-unopt>   316 | #define __UINT64_C(c) c##UL
> flutter-engine-debug-unopt>       |         ^
> flutter-engine-debug-unopt> 2 warnings generated.
> flutter-engine-debug-unopt> [7331/7572] ACTION //flutter/third_party/dart/utils/dart2bytecode:dart2bytecode_snapshot(//build/toolchain/linux:clang_arm64)
> ```
Thanks for pointing it out, although there's no useful information in this text. I'm rebuilding it.
