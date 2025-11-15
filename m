From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 1.40 -> 1.41
Date: Sat, 15 Nov 2025 15:35:18 +0000
Message-ID: <459521.c3536600261@nixpkgs.nixlore.dev>
In-Reply-To: <459521@nixpkgs.nixlore.dev>
References: <459521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459521#issuecomment-3536600261
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459521`
Commit: `c642b98568fd03baa1715fd884fcfb4a70ea57a4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- shadps4

  :white_check_mark: 3 packages built:

- renderdoc
- renderdoc.dev
- renderdoc.doc

---

Error logs: `x86_64-linux`

shadps4
<pre>[ 74%] Building CXX object CMakeFiles/shadps4.dir/src/core/libraries/pad/pad.cpp.o
[ 74%] Building CXX object CMakeFiles/shadps4.dir/src/core/libraries/system_gesture/system_gesture.cpp.o
[ 74%] Building CXX object CMakeFiles/shadps4.dir/src/core/libraries/videoout/driver.cpp.o
[ 74%] Building CXX object CMakeFiles/shadps4.dir/src/core/libraries/videoout/video_out.cpp.o
make[2]: *** [CMakeFiles/shadps4.dir/build.make:2311: CMakeFiles/shadps4.dir/src/core/libraries/save_data/dialog/savedatadialog_ui.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/src/core/libraries/libs.h:8,
                 from /build/source/src/core/libraries/libc_internal/libc_internal_io.cpp:11:
/build/source/src/core/libraries/libc_internal/libc_internal_io.cpp: In function 'void Libraries::LibcInternal::RegisterlibSceLibcInternalIo(Core::Loader::SymbolsResolver*)':
/build/source/src/core/tls.h:75:75: warning: ignoring attributes on template argument 'int (__attribute__((sysv_abi)) *)(char*, size_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, __m128, __m128, __m128, __m128, __m128, __m128, __m128, __m128)' {aka 'int (__attribute__((sysv_abi)) *)(char*, long unsigned int, long unsigned int, long unsigned int, long unsigned int, long unsigned int, long unsigned int, long unsigned int, long unsigned int, __m128, __m128, __m128, __m128, __m128, __m128, __m128, __m128)'} [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wignored-attributes-Wignored-attributes8;;]
   75 | #define HOST_CALL(func) (Core::HostCallWrapperImpl<decltype(&(func)), func>::wrap)
      |                                                                           ^
/build/source/src/core/libraries/libs.h:18:43: note: in expansion of macro 'HOST_CALL'
   18 |         auto func = reinterpret_cast<u64>(HOST_CALL(function));                                    \
      |                                           ^~~~~~~~~
/build/source/src/core/libraries/libc_internal/libc_internal_io.cpp:21:5: note: in expansion of macro 'LIB_FUNCTION'
   21 |     LIB_FUNCTION("eLdDw6l0-bU", "libSceLibcInternal", 1, "libSceLibcInternal", internal_snprintf);
      |     ^~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:565: CMakeFiles/shadps4.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
