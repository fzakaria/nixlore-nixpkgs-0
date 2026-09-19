From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.16.5 -> 1.18.2
Date: Sat, 19 Sep 2026 22:08:48 +0000
Message-ID: <564806.c5745652053@nixpkgs.nixlore.dev>
In-Reply-To: <564806@nixpkgs.nixlore.dev>
References: <564806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564806#issuecomment-5745652053
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564806`
Commit: `3aeacd2b31e4d2cf8ea7d7c2a6f66e3a16270d42`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- katago
- katagoCPU
- katagoTensorRT
- katagoWithCuda

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- katagoTensorRT

  :white_check_mark: 3 packages built:

- katago
- katagoCPU
- katagoWithCuda

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- katago
- katagoCPU

---

katago
<pre>/nix/var/nix/builds/nix-8010-1974017712/source/cpp/core/global.cpp:26:3: error: reference to unresolved using declaration
   26 |   quick_exit(EXIT_FAILURE);
      |   ^
/nix/store/9z187ss3liak3pngakax2ip7nb1dc7z5-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/cstdlib:149:1: note: using declaration annotated with &#x27;using_if_exists&#x27; here
  149 | using ::quick_exit _LIBCPP_USING_IF_EXISTS;
      | ^
/nix/var/nix/builds/nix-8010-1974017712/source/cpp/core/global.cpp:32:3: error: reference to unresolved using declaration
   32 |   quick_exit(EXIT_FAILURE);
      |   ^
/nix/store/9z187ss3liak3pngakax2ip7nb1dc7z5-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/cstdlib:149:1: note: using declaration annotated with &#x27;using_if_exists&#x27; here
  149 | using ::quick_exit _LIBCPP_USING_IF_EXISTS;
      | ^
/nix/var/nix/builds/nix-8010-1974017712/source/cpp/core/global.cpp:454:35: warning: format string is not a string literal [-Wformat-nonliteral]
  454 |     needed = vsnprintf(buf, size, fmt, ap);
      |                                   ^~~
1 warning and 2 errors generated.
make[2]: *** [CMakeFiles/katago.dir/build.make:79: CMakeFiles/katago.dir/core/global.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/katago.dir/all] Error 2
make: *** [Makefile:91: all] Error 2</pre>

katagoCPU
<pre>/nix/var/nix/builds/nix-8746-2857488272/source/cpp/core/global.cpp:26:3: error: reference to unresolved using declaration
   26 |   quick_exit(EXIT_FAILURE);
      |   ^
/nix/store/9z187ss3liak3pngakax2ip7nb1dc7z5-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/cstdlib:149:1: note: using declaration annotated with &#x27;using_if_exists&#x27; here
  149 | using ::quick_exit _LIBCPP_USING_IF_EXISTS;
      | ^
/nix/var/nix/builds/nix-8746-2857488272/source/cpp/core/global.cpp:32:3: error: reference to unresolved using declaration
   32 |   quick_exit(EXIT_FAILURE);
      |   ^
/nix/store/9z187ss3liak3pngakax2ip7nb1dc7z5-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/cstdlib:149:1: note: using declaration annotated with &#x27;using_if_exists&#x27; here
  149 | using ::quick_exit _LIBCPP_USING_IF_EXISTS;
      | ^
/nix/var/nix/builds/nix-8746-2857488272/source/cpp/core/global.cpp:454:35: warning: format string is not a string literal [-Wformat-nonliteral]
  454 |     needed = vsnprintf(buf, size, fmt, ap);
      |                                   ^~~
1 warning and 2 errors generated.
make[2]: *** [CMakeFiles/katago.dir/build.make:79: CMakeFiles/katago.dir/core/global.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/katago.dir/all] Error 2
make: *** [Makefile:91: all] Error 2</pre>
