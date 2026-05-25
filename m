From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Mon, 25 May 2026 00:58:34 +0000
Message-ID: <523139.c4530758607@nixpkgs.nixlore.dev>
In-Reply-To: <523139@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#issuecomment-4530758607
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523139 --additional-package folly.passthru.tests`
Commit: `3698fdf92f2213721271f38b701eefd3dc0fe17c`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- edencommon
- fb303
- fbthrift
- folly.passthru.tests.django
- python313Packages.pywatchman (folly.passthru.tests.pywatchman)
- watchman (folly.passthru.tests.watchman)
- python314Packages.pywatchman
- rs-git-fsmonitor
- wdt

  :white_check_mark: 4 packages built:

- fizz
- folly
- mvfst
- wangle

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- folly.passthru.tests.django
- python313Packages.pywatchman (folly.passthru.tests.pywatchman)
- watchman (folly.passthru.tests.watchman)
- mvfst
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle

---

fbthrift
<pre>[227/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/gen/module_types_cpp.cpp.o
[228/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/detail/Enum.cpp.o
[229/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/__/thrift/gen-cpp2/metadata_types_binary.cpp.o
[230/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/__/thrift/gen-cpp2/metadata_types_compact.cpp.o
[231/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/__/thrift/gen-cpp2/metadata_types.cpp.o
[232/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemTraits.cpp.o
FAILED: [code=1] thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemTraits.cpp.o
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_CONTEXT_DYN_LINK -DBOOST_CONTEXT_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DFMT_SHARED -DGFLAGS_IS_A_DLL=0 -DGLOG_USE_GLOG_EXPORT -DTHRIFT_HAVE_LIBSNAPPY=0 -Dthriftmetadata_EXPORTS -I/build/source/. -I/build/source/build -isystem /nix/store/0vagmnrk9br6jnszj7lczykqrx98akk9-double-conversion-3.3.1-dev/include -isystem /nix/store/nhhs4al56cwn8da8cy22w1wzidxb22yw-fast-float-8.2.5/include -isystem /nix/store/wwmv21k0c1g7w25iyf0xci5wk33l2581-libevent-2.1.12-dev/include -isystem /nix/store/91iczghslmxl3lafdy7z95cg76x2hiz7-xz-5.8.3-dev/include -isystem /nix/store/ghzpmxw39h3cr6n4wsqdsp41hpl4cvpz-lz4-1.10.0-dev/include -isystem /nix/store/8hl368k28iqm1s7ydk40imdn0xzi5cps-libiberty-15.2.0-dev/include/libiberty -isystem /nix/store/386zba5akg9xi4di3p0hcigwzm38abmw-libunwind-1.8.3-dev/include -O3 -DNDEBUG -std=c++20 -fPIC -fcoroutines -MD -MT thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemTraits.cpp.o -MF thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemTraits.cpp.o.d -o thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemTraits.cpp.o -c /build/source/thrift/lib/cpp2/dynamic/TypeSystemTraits.cpp
In file included from /build/source/./thrift/lib/cpp2/type/Any.h:26,
                 from /build/source/thrift/lib/cpp2/dynamic/TypeSystemTraits.cpp:18:
/build/source/build/thrift/lib/thrift/gen-cpp2/any_rep_types.h:11:10: fatal error: thrift/lib/thrift/gen-cpp2/type_types.h: No such file or directory
   11 | #include &quot;thrift/lib/thrift/gen-cpp2/type_types.h&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[233/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeId.cpp.o
[234/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/SerializableRecord.cpp.o
[235/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/SerializableTypeSystemBuilder.cpp.o
[236/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystem.cpp.o
[237/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemBuilder.cpp.o
ninja: build stopped: subcommand failed.</pre>

wdt
<pre>      |                                                constexpr
make[2]: *** [CMakeFiles/wdt_min.dir/build.make:121: CMakeFiles/wdt_min.dir/util/DirectorySourceQueue.cpp.o] Error 1
make[2]: *** [CMakeFiles/wdt_min.dir/build.make:107: CMakeFiles/wdt_min.dir/util/EncryptionUtils.cpp.o] Error 1
/nix/store/6jb4fpkhbmiym9bdbx3qmfsri0cb50qh-folly-2026.05.18.00-dev/include/folly/lang/ToAscii.h: In instantiation of &#x27;size_t folly::detail::to_ascii_size_clzll(uint64_t) [with long unsigned int Base = 10; size_t = long unsigned int; uint64_t = long unsigned int]&#x27;:
/nix/store/6jb4fpkhbmiym9bdbx3qmfsri0cb50qh-folly-2026.05.18.00-dev/include/folly/lang/ToAscii.h:232:34:   required from &#x27;size_t folly::detail::to_ascii_size_route(uint64_t) [with long unsigned int Base = 10; size_t = long unsigned int; uint64_t = long unsigned int]&#x27;
  232 |       ? to_ascii_size_clzll&lt;Base&gt;(v)
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/6jb4fpkhbmiym9bdbx3qmfsri0cb50qh-folly-2026.05.18.00-dev/include/folly/lang/ToAscii.h:352:43:   required from &#x27;size_t folly::to_ascii_size(uint64_t) [with long unsigned int Base = 10; size_t = long unsigned int; uint64_t = long unsigned int]&#x27;
  352 |   return detail::to_ascii_size_route&lt;Base&gt;(v);
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/6jb4fpkhbmiym9bdbx3qmfsri0cb50qh-folly-2026.05.18.00-dev/include/folly/lang/ToAscii.h:361:27:   required from here
  361 |   return to_ascii_size&lt;10&gt;(v);
      |          ~~~~~~~~~~~~~~~~~^~~
/nix/store/6jb4fpkhbmiym9bdbx3qmfsri0cb50qh-folly-2026.05.18.00-dev/include/folly/lang/ToAscii.h:219:61: error: &#x27;constexpr_pow&#x27; was not declared in this scope; did you mean &#x27;constexpr&#x27;?
  219 |   constexpr auto const blog2m = constexpr_log2(constexpr_pow(Base, 8));
      |                                                ~~~~~~~~~~~~~^~~~~~~~~
      |                                                constexpr
make[2]: *** [CMakeFiles/wdt_min.dir/build.make:79: CMakeFiles/wdt_min.dir/util/WdtSocket.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/wdt_min.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---

folly
<pre>[1010/1067] Linking CXX executable optional_test
[1011/1067] Building CXX object CMakeFiles/conv_test.dir/folly/test/ConvTest.cpp.o
[1012/1067] Building CXX object CMakeFiles/json_dynamic_converter_test.dir/folly/json/test/DynamicConverterTest.cpp.o
[1013/1067] Building CXX object CMakeFiles/range_test.dir/folly/test/RangeTest.cpp.o
In file included from /build/source/folly/test/RangeTest.cpp:17:
In member function &#x27;bool folly::Range&lt;Iter&gt;::replaceAt(size_t, const_range_type) [with Iter = char*]&#x27;,
    inlined from &#x27;virtual void ReplaceAt_exhaustiveTest_Test::TestBody()&#x27; at /build/source/folly/test/RangeTest.cpp:1385:3:
/build/source/folly/Range.h:1103:14: warning: array subscript -3 is outside array bounds of &#x27;char [28]&#x27; [-Warray-bounds=]
 1103 |     std::copy(replacement.begin(), replacement.end(), begin() + pos);
      |     ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/folly/test/RangeTest.cpp: In member function &#x27;virtual void ReplaceAt_exhaustiveTest_Test::TestBody()&#x27;:
/build/source/folly/test/RangeTest.cpp:1366:8: note: at offset -3 into object &#x27;input&#x27; of size 28
 1366 |   char input[] = &quot;this is nice and long input&quot;;
      |        ^~~~~
[1014/1067] Building CXX object CMakeFiles/json_json_test.dir/folly/json/test/JsonTest.cpp.o
[1015/1067] Building CXX object CMakeFiles/synchronized_test.dir/folly/test/SynchronizedTest.cpp.o
[1016/1067] Building CXX object CMakeFiles/json_dynamic_test.dir/folly/json/test/DynamicTest.cpp.o
[1017/1067] Building CXX object CMakeFiles/string_test.dir/folly/test/StringTest.cpp.o
[1018/1067] Building CXX object CMakeFiles/container_f14_map_test.dir/folly/container/test/F14MapTest.cpp.o
ninja: build stopped: subcommand failed.</pre>
