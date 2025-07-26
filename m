From: "botnk" <botnk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shader-slang: 2025.12.1 -> 2025.14.3
Date: Sat, 26 Jul 2025 02:17:03 +0000
Message-ID: <427622.c3121003683@nixpkgs.nixlore.dev>
In-Reply-To: <427622@nixpkgs.nixlore.dev>
References: <427622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427622#issuecomment-3121003683
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427622`
Commit: `4ae5b375f3295830bd5019d94103f4783a076d22`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- shader-slang
- shader-slang.debug
- shader-slang.dev
- shader-slang.doc

---

Error logs: `x86_64-linux`

shader-slang
<pre>[418/755] Building CXX object source/slang/CMakeFiles/slang-common-objects.dir/RelWithDebInfo/__/slang-record-replay/record/slang-entrypoint.cpp.o
[419/755] Building CXX object source/slang/CMakeFiles/slang-common-objects.dir/RelWithDebInfo/__/slang-record-replay/record/slang-filesystem.cpp.o
[420/755] Building CXX object source/slang/CMakeFiles/slang-common-objects.dir/RelWithDebInfo/slang-vm-inst-impl.cpp.o
[421/755] Building CXX object source/slang/CMakeFiles/slang-common-objects.dir/RelWithDebInfo/__/slang-record-replay/record/slang-global-session.cpp.o
[422/755] Building CXX object source/slang/CMakeFiles/slang-common-objects.dir/RelWithDebInfo/__/slang-record-replay/record/slang-module.cpp.o
[423/755] Building CXX object source/slang/CMakeFiles/slang-common-objects.dir/RelWithDebInfo/__/slang-record-replay/record/slang-type-conformance.cpp.o
[424/755] Building CXX object source/slang/CMakeFiles/slang-common-objects.dir/RelWithDebInfo/__/slang-record-replay/record/slang-session.cpp.o
[425/755] Building CXX object source/slang/CMakeFiles/slang-common-objects.dir/RelWithDebInfo/__/slang-record-replay/util/record-utility.cpp.o
[426/755] Building CXX object tools/CMakeFiles/platform.dir/RelWithDebInfo/platform/gui.cpp.o
FAILED: tools/CMakeFiles/platform.dir/RelWithDebInfo/platform/gui.cpp.o
/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/g++ -DNOMINMAX -DSLANG_ENABLE_DXIL_SUPPORT=1 -DSLANG_ENABLE_XLIB=1 -DSLANG_PLATFORM_DYNAMIC -DSLANG_PLATFORM_DYNAMIC_EXPORT -DSLANG_STATIC -DUNICODE -DVC_EXTRALEAN -DWIN32_LEAN_AND_MEAN -D_UNICODE -Dplatform_EXPORTS -DCMAKE_INTDIR=\"RelWithDebInfo\" -I/build/source/tools -I/build/source/tools/platform -I/build/source/tools/if -I"/build/source/tools/(" -I/build/source/tools/not -I/build/source/tools/OFF -I"/build/source/tools/)" -I/build/source/external -I/build/source/tools/else -I/build/source/tools/endif -I/build/source/source -I/build/source/include -isystem /build/source/external/imgui -isystem /build/source/external/unordered_dense/include -isystem /build/source/external/stb -O2 -g -DNDEBUG -std=gnu++20 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -g -Wall -Wno-switch -Wno-parentheses -Wno-unused-local-typedefs -Wno-class-memaccess -Wno-reorder -Wno-invalid-offsetof -Werror=return-local-addr -Wno-error=unused-but-set-variable -Wnarrowing -Wno-unused-variable -Wno-unused-parameter -Wno-sign-compare -Wno-unused-function -Wno-unused-value -Wno-unused-but-set-variable -Wno-implicit-fallthrough -Wno-missing-field-initializers -Wno-strict-aliasing -Wno-maybe-uninitialized -MD -MT tools/CMakeFiles/platform.dir/RelWithDebInfo/platform/gui.cpp.o -MF tools/CMakeFiles/platform.dir/RelWithDebInfo/platform/gui.cpp.o.d -o tools/CMakeFiles/platform.dir/RelWithDebInfo/platform/gui.cpp.o -c /build/source/tools/platform/gui.cpp
In file included from /build/source/tools/platform/gui.cpp:2:
/build/source/tools/platform/gui.h:10:10: fatal error: slang-rhi.h: No such file or directory
   10 | #include <slang-rhi.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
[427/755] Building CXX object tools/CMakeFiles/slang-bootstrap.dir/RelWithDebInfo/__/source/slangc/main.cpp.o
[428/755] Building CXX object tools/CMakeFiles/platform.dir/RelWithDebInfo/platform/linux/x11-key-code.cpp.o
[429/755] Linking CXX shared library generators/RelWithDebInfo/lib/libslang-without-embedded-core-module.so
ninja: build stopped: subcommand failed.</pre>
