From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: 1.8.2505.1 -> 1.9.2602
Date: Sun, 19 Apr 2026 20:34:02 +0000
Message-ID: <496932.c4276760934@nixpkgs.nixlore.dev>
In-Reply-To: <496932@nixpkgs.nixlore.dev>
References: <496932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496932#issuecomment-4276760934
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496932`
Commit: `043a5a82d669184afc354b5a861de5984eaaf8c2`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mariokart64recomp
- zelda64recomp

  :white_check_mark: 8 packages built:

- directx-shader-compiler
- directx-shader-compiler.dev
- hyperspeedcube
- rbdoom-3-bfg
- rgp
- sdl3-shadercross
- sdl3-shadercross.dev
- sdl3-shadercross.lib

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- directx-shader-compiler
- directx-shader-compiler.dev
- rbdoom-3-bfg
- sdl3-shadercross
- sdl3-shadercross.dev
- sdl3-shadercross.lib

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- directx-shader-compiler
- directx-shader-compiler.dev
- rbdoom-3-bfg

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- directx-shader-compiler
- directx-shader-compiler.dev
- rbdoom-3-bfg

---

Error logs: `x86_64-darwin`

directx-shader-compiler
<pre>      |          ^
/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__type_traits/is_nothrow_constructible.h:24:29: note: marked &#x27;_Clang::no_specializations&#x27; here
   24 | struct _LIBCPP_TEMPLATE_VIS _LIBCPP_NO_SPECIALIZATIONS is_nothrow_constructible
      |                             ^
/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__config:1195:9: note: expanded from macro &#x27;_LIBCPP_NO_SPECIALIZATIONS&#x27;
 1195 |       [[_Clang::__no_specializations__(&quot;Users are not allowed to specialize this standard library entity&quot;)]]
      |         ^
In file included from /nix/var/nix/builds/nix-62479-53859531/source/lib/Support/APInt.cpp:16:
In file included from /nix/var/nix/builds/nix-62479-53859531/source/include/llvm/ADT/FoldingSet.h:20:
/nix/var/nix/builds/nix-62479-53859531/source/include/llvm/ADT/StringRef.h:587:10: error: &#x27;is_nothrow_constructible&#x27; cannot be specialized: Users are not allowed to specialize this standard library entity [-Winvalid-specialization]
  587 |   struct is_nothrow_constructible &lt;std::string, const llvm::StringRef &amp;&gt;
      |          ^
/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__type_traits/is_nothrow_constructible.h:24:29: note: marked &#x27;_Clang::no_specializations&#x27; here
   24 | struct _LIBCPP_TEMPLATE_VIS _LIBCPP_NO_SPECIALIZATIONS is_nothrow_constructible
      |                             ^
/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__config:1195:9: note: expanded from macro &#x27;_LIBCPP_NO_SPECIALIZATIONS&#x27;
 1195 |       [[_Clang::__no_specializations__(&quot;Users are not allowed to specialize this standard library entity&quot;)]]
      |         ^
3 errors generated.
ninja: build stopped: subcommand failed.</pre>

---

Error logs: `aarch64-darwin`

directx-shader-compiler
<pre>      |          ^
/nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__type_traits/is_nothrow_constructible.h:24:29: note: marked &#x27;_Clang::no_specializations&#x27; here
   24 | struct _LIBCPP_TEMPLATE_VIS _LIBCPP_NO_SPECIALIZATIONS is_nothrow_constructible
      |                             ^
/nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__config:1195:9: note: expanded from macro &#x27;_LIBCPP_NO_SPECIALIZATIONS&#x27;
 1195 |       [[_Clang::__no_specializations__(&quot;Users are not allowed to specialize this standard library entity&quot;)]]
      |         ^
In file included from /nix/var/nix/builds/nix-51506-2315961903/source/lib/Support/APInt.cpp:16:
In file included from /nix/var/nix/builds/nix-51506-2315961903/source/include/llvm/ADT/FoldingSet.h:20:
/nix/var/nix/builds/nix-51506-2315961903/source/include/llvm/ADT/StringRef.h:587:10: error: &#x27;is_nothrow_constructible&#x27; cannot be specialized: Users are not allowed to specialize this standard library entity [-Winvalid-specialization]
  587 |   struct is_nothrow_constructible &lt;std::string, const llvm::StringRef &amp;&gt;
      |          ^
/nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__type_traits/is_nothrow_constructible.h:24:29: note: marked &#x27;_Clang::no_specializations&#x27; here
   24 | struct _LIBCPP_TEMPLATE_VIS _LIBCPP_NO_SPECIALIZATIONS is_nothrow_constructible
      |                             ^
/nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__config:1195:9: note: expanded from macro &#x27;_LIBCPP_NO_SPECIALIZATIONS&#x27;
 1195 |       [[_Clang::__no_specializations__(&quot;Users are not allowed to specialize this standard library entity&quot;)]]
      |         ^
3 errors generated.
ninja: build stopped: subcommand failed.</pre>
