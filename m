From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2025.10.13.00 -> 2026.01.05.00
Date: Tue, 06 Jan 2026 07:13:18 +0000
Message-ID: <477363.c3713446076@nixpkgs.nixlore.dev>
In-Reply-To: <477363@nixpkgs.nixlore.dev>
References: <477363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477363#issuecomment-3713446076
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477363`
Commit: [`5b01f39453e378c987b625fdd61c83a6508df40c`](https://github.com/NixOS/nixpkgs/commit/5b01f39453e378c987b625fdd61c83a6508df40c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b01f39453e378c987b625fdd61c83a6508df40c..pull/477363/head))
Merge: [`9a18d3664e6d4de5e401036a194929a6e8047a93`](https://github.com/NixOS/nixpkgs/commit/9a18d3664e6d4de5e401036a194929a6e8047a93)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20739663469

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477363-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/swkg0n1477wl0jzxzr4dx8z0nayiadzb-fizz-2025.10.13.00 \
  /nix/store/7qklpq5hqysmif8j73cbx047mxhvgaa6-fizz-2025.10.13.00-bin \
  /nix/store/02m7sv400ydd331x9dxpipflqfg32lqw-fizz-2025.10.13.00-dev \
  /nix/store/j2d4cvq2zrn0iz31qzkdc64sbbng4gmy-folly-2026.01.05.00 \
  /nix/store/zbimccmvaqlg2w0l3xkz9pyihi1jfylk-folly-2026.01.05.00-dev \
  /nix/store/pnj0018a1jk9z9nh4pjghq8ql6gl38z1-mvfst-2025.10.13.00 \
  /nix/store/8qznqc3zarys5mrv16ghanvgxjcsgz6p-mvfst-2025.10.13.00-bin \
  /nix/store/vbp1y4f88mhxln9h96a9286vxwahz7mc-mvfst-2025.10.13.00-dev \
  /nix/store/7rjcni7i8ajclchdk6zxg3ch6r6x23n8-wdt-1.27.1612021-unstable-2025-11-18
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477363-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3l2z2rxsxmdz54f8n22ba07mk18j3f4z-fizz-2025.10.13.00 \
  /nix/store/bf225asfv4msgm5c7lgddcmm7h31l109-fizz-2025.10.13.00-bin \
  /nix/store/33sd55yhgr0ncharaw15jyhb4vf7j858-fizz-2025.10.13.00-dev \
  /nix/store/xhn63wwcjkzxspk1clnqh033hgqjp7ia-folly-2026.01.05.00 \
  /nix/store/nkbj2ayrnd7lbz174sk2z014npc5w673-folly-2026.01.05.00-dev \
  /nix/store/ifygwklc7fv36rabxj3md2i1rzd1gk8j-mvfst-2025.10.13.00 \
  /nix/store/60llhvx2v90pd4f1y83m43nr8w50r4n2-mvfst-2025.10.13.00-bin \
  /nix/store/l36b8f63ym92hxnq4n2kkj09p7j7agkv-mvfst-2025.10.13.00-dev \
  /nix/store/iz43p7g83azwc16phn96j5zhhfymxrzi-wangle-2025.10.13.00 \
  /nix/store/08jmhkmcpdp8rhpny12xj1hvxsx5xwza-wangle-2025.10.13.00-dev
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477363-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/050i3yp3388qmqnbkg0cm9kkvimpsnl5-fizz-2025.10.13.00 \
  /nix/store/42vhfp9k21a5n3lrr9h7cqf9df5jzn18-fizz-2025.10.13.00-bin \
  /nix/store/vg2m8ccw1g36nf3kl4l2vcza47sap2c4-fizz-2025.10.13.00-dev \
  /nix/store/h1sgbc86b3sa0114cbxs0izqjvgw004m-folly-2026.01.05.00 \
  /nix/store/va6l5789177kn6q0x6caqbn5kqwkzrc7-folly-2026.01.05.00-dev \
  /nix/store/r8c3gd3dr3niq09ymyi5ml63cyaya9vj-mvfst-2025.10.13.00 \
  /nix/store/mfg88731rqd2w7mpcl5gakkhd23pb4w2-mvfst-2025.10.13.00-bin \
  /nix/store/x5x1ghccjglh6rp31165cbp2fkjji5ig-mvfst-2025.10.13.00-dev \
  /nix/store/mnzfa3ndjblwm8nk5j1fwl09ajqsv867-wangle-2025.10.13.00 \
  /nix/store/rdbg9cxcgw8k0cmyfsm7pfx3v8g5gdiy-wangle-2025.10.13.00-dev
```
---
### `x86_64-linux`

  :x: 23 packages failed to build:

- buck
- edencommon
- edencommon.dev
- fb303
- fb303.dev
- fbthrift
- fbthrift.lib
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- mailmanPackages.postorius
- mailmanPackages.postorius.dist
- pretix
- pretix.dist
- python313Packages.pywatchman
- python313Packages.pywatchman.dist
- python314Packages.pywatchman
- python314Packages.pywatchman.dist
- rs-git-fsmonitor
- wangle
- wangle.dev
- watchman

  :white_check_mark: 9 packages built:

- fizz
- fizz.bin
- fizz.dev
- folly
- folly.dev
- mvfst
- mvfst.bin
- mvfst.dev
- wdt

---

Error logs: `x86_64-linux`

wangle
<pre>[  FAILED  ] TestInMemoryTicket.TestUpdateInMemoryTicket (6000 ms)
[----------] 2 tests from TestInMemoryTicket (6001 ms total)

[----------] Global test environment tear-down
[==========] 2 tests from 1 test suite ran. (6001 ms total)
[  PASSED  ] 1 test.
[  FAILED  ] 1 test, listed below:
[  FAILED  ] TestInMemoryTicket.TestUpdateInMemoryTicket

 1 FAILED TEST

12/12 Test #13: TLSCredProcessorTest .................   Passed   63.07 sec

92% tests passed, 1 tests failed out of 12

Total Test time (real) =  63.18 sec

The following tests FAILED:
	 14 - TLSInMemoryTicketProcessorTest (Failed)
Errors while running CTest</pre>

---
### `aarch64-linux`

  :x: 21 packages failed to build:

- buck
- edencommon
- edencommon.dev
- fb303
- fb303.dev
- fbthrift
- fbthrift.lib
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- mailmanPackages.postorius
- mailmanPackages.postorius.dist
- pretix
- pretix.dist
- python313Packages.pywatchman
- python313Packages.pywatchman.dist
- python314Packages.pywatchman
- python314Packages.pywatchman.dist
- rs-git-fsmonitor
- watchman

  :white_check_mark: 10 packages built:

- fizz
- fizz.bin
- fizz.dev
- folly
- folly.dev
- mvfst
- mvfst.bin
- mvfst.dev
- wangle
- wangle.dev

---

Error logs: `aarch64-linux`

fbthrift
<pre>  167 | FOLLY_NODISCARD auto makeOrderedHashGuard(Accumulator&amp; accumulator) {
      | ^~~~~~~~~~~~~~~
      | FMT_NODISCARD
/build/source/./thrift/lib/cpp2/op/DeterministicAccumulator.h:173:1: error: &#x27;FOLLY_NODISCARD&#x27; does not name a type; did you mean &#x27;FMT_NODISCARD&#x27;?
  173 | FOLLY_NODISCARD auto makeUnorderedHashGuard(Accumulator&amp; accumulator) {
      | ^~~~~~~~~~~~~~~
      | FMT_NODISCARD
In file included from /build/source/./thrift/lib/cpp2/op/detail/Hash.h:24:
/build/source/./thrift/lib/cpp2/op/detail/HashProtocol.h:76:1: error: &#x27;FOLLY_NODISCARD&#x27; does not name a type; did you mean &#x27;FMT_NODISCARD&#x27;?
   76 | FOLLY_NODISCARD auto makeContainerHashGuard(Accumulator&amp; acc, uint32_t size) {
      | ^~~~~~~~~~~~~~~
      | FMT_NODISCARD
/build/source/./thrift/lib/cpp2/op/detail/Hash.h: In member function &#x27;auto apache::thrift::op::detail::Hash&lt;Tag, Hasher&gt;::operator()(const T&amp;) const&#x27;:
/build/source/./thrift/lib/cpp2/op/detail/Hash.h:89:24: error: there are no arguments to &#x27;makeDeterministicAccumulator&#x27; that depend on a template parameter, so a declaration of &#x27;makeDeterministicAccumulator&#x27; must be available [-Wtemplate-body]
   89 |     auto accumulator = makeDeterministicAccumulator&lt;
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   90 |         std::conditional_t&lt;std::is_void_v&lt;Hasher&gt;, StdHasher, Hasher&gt;&gt;();
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/./thrift/lib/cpp2/op/detail/Hash.h:89:24: note: (if you use &#x27;-fpermissive&#x27;, G++ will accept your code, but allowing the use of an undeclared name is deprecated)
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 23 packages failed to build:

- buck
- edencommon
- edencommon.dev
- fb303
- fb303.dev
- fbthrift
- fbthrift.lib
- fizz
- fizz.bin
- fizz.dev
- folly
- folly.dev
- mvfst
- mvfst.bin
- mvfst.dev
- python313Packages.pywatchman
- python313Packages.pywatchman.dist
- python314Packages.pywatchman
- python314Packages.pywatchman.dist
- rs-git-fsmonitor
- wangle
- wangle.dev
- watchman

---

Error logs: `x86_64-darwin`

folly
<pre>[646/1029] Building CXX object CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o
FAILED: [code=1] CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o
/nix/store/2di6h0ns24lld4knilkxxrgpnk18jyy8-clang-wrapper-21.1.7/bin/clang++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_CONTEXT_DYN_LINK -DBOOST_CONTEXT_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DBOOST_THREAD_DYN_LINK -DBOOST_THREAD_NO_LIB -DFMT_SHARED -DFOLLY_XLOG_STRIP_PREFIXES=\&quot;/nix/build/nix-14045-2839296626/source:/nix/build/nix-14045-2839296626/source/build\&quot; -DGFLAGS_IS_A_DLL=0 -DGLOG_USE_GFLAGS -DGLOG_USE_GLOG_EXPORT -DGTEST_LINKED_AS_SHARED_LIBRARY=1 -D_GNU_SOURCE -D_REENTRANT -I/nix/build/nix-14045-2839296626/source -I/nix/build/nix-14045-2839296626/source/build -I/nix/store/z8nz0acbkfbm3xvl44dx7qd8sirk7n7a-libiberty-15.2.0-dev/include/libiberty -O3 -DNDEBUG -g -Wall -Wextra -O3 -std=gnu++20 -arch x86_64 -isysroot /nix/store/8zd6sdzan3prxdvgj8fmzsm2if34la4q-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -g -finput-charset=UTF-8 -fsigned-char -Wall -Wno-deprecated -Wno-deprecated-declarations -Wno-sign-compare -Wno-unused -Wuninitialized -Wunused-label -Wunused-result -Wno-noexcept-type -Wno-nullability-completeness -Wno-inconsistent-missing-override -faligned-new -fopenmp -MD -MT CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o -MF CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o.d -o CMakeFiles/memset_benchmark.dir/folly/test/MemsetBenchmark.cpp.o -c /nix/build/nix-14045-2839296626/source/folly/test/MemsetBenchmark.cpp
/nix/build/nix-14045-2839296626/source/folly/test/MemsetBenchmark.cpp:44:20: error: invalid alignment value
   44 |   __asm__ volatile(&quot;.align 64\n&quot;);
      |                    ^
&lt;inline asm&gt;:1:9: note: instantiated into assembly here
    1 |         .align 64
      |                ^
/nix/build/nix-14045-2839296626/source/folly/test/MemsetBenchmark.cpp:44:20: error: invalid alignment value
   44 |   __asm__ volatile(&quot;.align 64\n&quot;);
      |                    ^
&lt;inline asm&gt;:1:9: note: instantiated into assembly here
    1 |         .align 64
      |                ^
error: cannot encode offset of relocations; object file too large
3 errors generated.
[647/1029] Building CXX object CMakeFiles/memory_test.dir/folly/test/MemoryTest.cpp.o
[648/1029] Building CXX object CMakeFiles/lang_to_ascii_benchmark.dir/folly/lang/test/ToAsciiBench.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- edencommon
- edencommon.dev
- fb303
- fb303.dev
- fbthrift
- fbthrift.lib
- python313Packages.pywatchman
- python313Packages.pywatchman.dist
- python314Packages.pywatchman
- python314Packages.pywatchman.dist
- rs-git-fsmonitor
- watchman

  :white_check_mark: 10 packages built:

- fizz
- fizz.bin
- fizz.dev
- folly
- folly.dev
- mvfst
- mvfst.bin
- mvfst.dev
- wangle
- wangle.dev

---

Error logs: `aarch64-darwin`

fbthrift
<pre>      | ^
/nix/build/nix-24724-822336234/source/./thrift/lib/cpp2/op/DeterministicAccumulator.h:173:1: error: unknown type name &#x27;FOLLY_NODISCARD&#x27;
  173 | FOLLY_NODISCARD auto makeUnorderedHashGuard(Accumulator&amp; accumulator) {
      | ^
In file included from /nix/build/nix-24724-822336234/source/build/thrift/lib/thrift/gen-cpp2/RpcMetadata_types.cpp:7:
In file included from /nix/build/nix-24724-822336234/source/build/thrift/lib/thrift/gen-cpp2/RpcMetadata_types.tcc:9:
In file included from /nix/build/nix-24724-822336234/source/build/thrift/lib/thrift/gen-cpp2/RpcMetadata_types.h:10:
In file included from /nix/build/nix-24724-822336234/source/./thrift/lib/cpp2/gen/module_types_h.h:34:
In file included from /nix/build/nix-24724-822336234/source/./thrift/lib/cpp2/Adapter.h:21:
In file included from /nix/build/nix-24724-822336234/source/./thrift/lib/cpp2/op/Clear.h:21:
In file included from /nix/build/nix-24724-822336234/source/./thrift/lib/cpp2/op/detail/Clear.h:30:
In file included from /nix/build/nix-24724-822336234/source/./thrift/lib/cpp2/op/Compare.h:21:
In file included from /nix/build/nix-24724-822336234/source/./thrift/lib/cpp2/op/detail/Compare.h:30:
In file included from /nix/build/nix-24724-822336234/source/./thrift/lib/cpp2/op/Hash.h:20:
In file included from /nix/build/nix-24724-822336234/source/./thrift/lib/cpp2/op/detail/Hash.h:24:
/nix/build/nix-24724-822336234/source/./thrift/lib/cpp2/op/detail/HashProtocol.h:76:1: error: unknown type name &#x27;FOLLY_NODISCARD&#x27;
   76 | FOLLY_NODISCARD auto makeContainerHashGuard(Accumulator&amp; acc, uint32_t size) {
      | ^
4 errors generated.
ninja: build stopped: subcommand failed.</pre>
