From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-umd: init 0.9.6
Date: Fri, 05 Jun 2026 21:23:33 +0000
Message-ID: <494239.c4635629753@nixpkgs.nixlore.dev>
In-Reply-To: <494239@nixpkgs.nixlore.dev>
References: <494239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494239#issuecomment-4635629753
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494239`
Commit: `d4e7b4faabbd612b6a665bb3ce5bdbabbab87ea0`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- nanobench
- tt-logger
- tt-umd

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- nanobench
- tt-logger
- tt-umd

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- nanobench

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nanobench

---

nanobench
<pre>    8 |     ankerl::nanobench::Bench bench;
      |     ^
      |                              const
501 warnings and 1 error generated.
Error while processing /nix/var/nix/builds/nix-24687-3729353528/source/src/test/example_always_the_same.cpp.
Suppressed 505 warnings (459 in non-user code, 46 NOLINT).
Use -header-filter=.* to display errors from all non-system headers. Use -system-headers to display errors from system headers as well.
42 warnings treated as errors
make[2]: *** [CMakeFiles/nb.dir/build.make:107: CMakeFiles/nb.dir/src/test/example_always_the_same.cpp.o] Error 1
/nix/var/nix/builds/nix-24687-3729353528/source/src/test/thirdparty/doctest/doctest.h:437:10: error: &#x27;ciso646&#x27; file not found [clang-diagnostic-error]
  437 | #include &lt;ciso646&gt;
      |          ^~~~~~~~~
7469 warnings and 1 error generated.
Error while processing /nix/var/nix/builds/nix-24687-3729353528/source/src/test/app/doctest.cpp.
Suppressed 7497 warnings (7469 in non-user code, 28 NOLINT).
Use -header-filter=.* to display errors from all non-system headers. Use -system-headers to display errors from system headers as well.
Found compiler error(s).
make[2]: *** [CMakeFiles/nb.dir/build.make:93: CMakeFiles/nb.dir/src/test/app/doctest.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:219: CMakeFiles/nb.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---

nanobench
<pre>  585 |     inline double uniform01() noexcept;
      |     ^
      |     LIBC_INLINE
/nix/var/nix/builds/nix-73472-640400280/source/src/include/nanobench.h:606:5: error: &#x27;rotl&#x27; must be tagged with the LIBC_INLINE macro; the macro should be placed at the beginning of the declaration [llvmlibc-inline-function-decl,-warnings-as-errors]
  606 |     static constexpr uint64_t rotl(uint64_t x, unsigned k) noexcept;
      |     ^
      |     LIBC_INLINE
/nix/var/nix/builds/nix-73472-640400280/source/src/include/nanobench.h:1027:2: error: preprocessor condition can be written more concisely using &#x27;#ifdef&#x27; [readability-use-concise-preprocessor-directives,-warnings-as-errors]
 1027 | #if defined(_MSC_VER)
      |  ^~ ~~~~~~~~~~~~~~~~~
      |  ifdef _MSC_VER
/nix/var/nix/builds/nix-73472-640400280/source/src/include/nanobench.h:1046:6: error: preprocessor condition can be written more concisely using &#x27;#ifdef&#x27; [readability-use-concise-preprocessor-directives,-warnings-as-errors]
 1046 | #    if defined(__clang__)
      |      ^~ ~~~~~~~~~~~~~~~~~~
      |      ifdef __clang__
/nix/var/nix/builds/nix-73472-640400280/source/src/include/nanobench.h:1116:5: error: &#x27;mapRangeMeasure&#x27; must be tagged with the LIBC_INLINE macro; the macro should be placed at the beginning of the declaration [llvmlibc-inline-function-decl,-warnings-as-errors]
 1116 |     static RangeMeasure mapRangeMeasure(RangeMeasure data, Op op) {
      |     ^
      |     LIBC_INLINE
/nix/var/nix/builds/nix-73472-640400280/source/src/include/nanobench.h:1126:5: error: &#x27;BigO&#x27; must be tagged with the LIBC_INLINE</pre>
