From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdrhistogram_c: fix pkgsStatic build
Date: Tue, 11 Aug 2026 10:10:53 +0000
Message-ID: <551082.c5251788806@nixpkgs.nixlore.dev>
In-Reply-To: <551082@nixpkgs.nixlore.dev>
References: <551082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551082#issuecomment-5251788806
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551082 --pkgs=pkgsStatic --package hdrhistogram_c --package nodejs_24 --package nodejs_26 --package dragonflydb --package intel-llvm --package nodejs_22`
Commit: `2c27e0e3ae83b81425193d5b4951584e43265798`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- pkgsStatic.dragonflydb
- pkgsStatic.intel-llvm
- pkgsStatic.nodejs_22
- pkgsStatic.nodejs_24
- pkgsStatic.nodejs_26

  :white_check_mark: 1 package built:

- pkgsStatic.hdrhistogram_c

---

pkgsStatic.dragonflydb
<pre>[2/709] Linking CXX static library _deps/abseil_cpp-build/absl/debugging/libabsl_utf8_for_code_point.a
FAILED: [code=1] _deps/abseil_cpp-build/absl/debugging/libabsl_utf8_for_code_point.a
: &amp;&amp; /nix/store/d1kvybl5zw7rgk2bqqzk6v8cqb7wkmba-cmake-4.3.4/bin/cmake -E rm -f _deps/abseil_cpp-build/absl/debugging/libabsl_utf8_for_code_point.a &amp;&amp; /nix/store/37nxhcsqbv6b34wl1bv8a0qynsy561b7-gcc-15.3.0-x86_64-unknown-linux-musl/bin/gcc-ar qc _deps/abseil_cpp-build/absl/debugging/libabsl_utf8_for_code_point.a  _deps/abseil_cpp-build/absl/debugging/CMakeFiles/absl_utf8_for_code_point.dir/internal/utf8_for_code_point.cc.o &amp;&amp; /nix/store/37nxhcsqbv6b34wl1bv8a0qynsy561b7-gcc-15.3.0-x86_64-unknown-linux-musl/bin/gcc-ranlib _deps/abseil_cpp-build/absl/debugging/libabsl_utf8_for_code_point.a &amp;&amp; :
/nix/store/37nxhcsqbv6b34wl1bv8a0qynsy561b7-gcc-15.3.0-x86_64-unknown-linux-musl/bin/gcc-ar: Cannot find binary &#x27;ar&#x27;
[3/709] Building CXX object _deps/abseil_cpp-build/absl/strings/CMakeFiles/absl_strings_internal.dir/internal/utf8.cc.o
[4/709] Building CXX object _deps/abseil_cpp-build/absl/base/CMakeFiles/absl_base.dir/internal/unscaledcycleclock.cc.o
[5/709] Building CXX object _deps/abseil_cpp-build/absl/base/CMakeFiles/absl_spinlock_wait.dir/internal/spinlock_wait.cc.o
[6/709] Building CXX object _deps/abseil_cpp-build/absl/base/CMakeFiles/absl_log_severity.dir/log_severity.cc.o
[7/709] Building CXX object _deps/abseil_cpp-build/absl/strings/CMakeFiles/absl_string_view.dir/string_view.cc.o
[8/709] Building CXX object _deps/abseil_cpp-build/absl/strings/CMakeFiles/absl_strings_internal.dir/internal/ostringstream.cc.o
[9/709] Building CXX object _deps/abseil_cpp-build/absl/base/CMakeFiles/absl_raw_logging_internal.dir/internal/raw_logging.cc.o
[10/709] Building CXX object _deps/abseil_cpp-build/absl/base/CMakeFiles/absl_throw_delegate.dir/internal/throw_delegate.cc.o
[11/709] Building CXX object _deps/abseil_cpp-build/absl/base/CMakeFiles/absl_base.dir/internal/spinlock.cc.o
[12/709] Building CXX object _deps/abseil_cpp-build/absl/debugging/CMakeFiles/absl_decode_rust_punycode.dir/internal/decode_rust_punycode.cc.o
[13/709] Building CXX object _deps/abseil_cpp-build/absl/strings/CMakeFiles/absl_strings_internal.dir/internal/escaping.cc.o
[14/709] Building CXX object _deps/abseil_cpp-build/absl/base/CMakeFiles/absl_base.dir/internal/sysinfo.cc.o
[15/709] Building CXX object _deps/abseil_cpp-build/absl/base/CMakeFiles/absl_base.dir/internal/thread_identity.cc.o
[16/709] Building CXX object _deps/abseil_cpp-build/absl/numeric/CMakeFiles/absl_int128.dir/int128.cc.o
[17/709] Building CXX object _deps/abseil_cpp-build/absl/base/CMakeFiles/absl_base.dir/internal/cycleclock.cc.o
ninja: build stopped: subcommand failed.</pre>
