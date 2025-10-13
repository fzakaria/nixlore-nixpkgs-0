From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_audiolib: fix missing ogg input, cmake deprecation warning
Date: Mon, 13 Oct 2025 19:03:33 +0000
Message-ID: <451749.c3398714225@nixpkgs.nixlore.dev>
In-Reply-To: <451749@nixpkgs.nixlore.dev>
References: <451749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451749#issuecomment-3398714225
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451749`
Commit: [`3eab7c2f813dbeac58fd219f6201115dd3f9de35`](https://github.com/NixOS/nixpkgs/commit/3eab7c2f813dbeac58fd219f6201115dd3f9de35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3eab7c2f813dbeac58fd219f6201115dd3f9de35..pull/451749/head))
Merge: [`350f9853b933c04e9cee8ec1d565a8abe5205101`](https://github.com/NixOS/nixpkgs/commit/350f9853b933c04e9cee8ec1d565a8abe5205101)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/18475439246

---
### `x86_64-linux`

  :x: 1 package failed to build:

- devilutionx

  :white_check_mark: 1 package built:

- SDL_audiolib

---
### `aarch64-linux`

  :x: 1 package failed to build:

- devilutionx

  :white_check_mark: 1 package built:

- SDL_audiolib

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- SDL_audiolib

---

Error logs: `x86_64-darwin`

SDL_audiolib
<pre> 2364 |       using char_type = fmt::remove_cvref_t&lt;decltype(s[0])&gt;;               \
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2365 |       FMT_MAYBE_UNUSED FMT_CONSTEXPR explicit                              \
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2366 |       operator fmt::basic_string_view&lt;char_type&gt;() const {                 \
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2367 |         return fmt::detail_exported::compile_string_to_view&lt;char_type&gt;(s); \
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2368 |       }                                                                    \
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2369 |     };                                                                     \
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2370 |     return FMT_COMPILE_STRING();                                           \
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2371 |   }()
      |   ~~~
2 warnings and 2 errors generated.
make[2]: *** [3rdparty/fmt/CMakeFiles/fmt.dir/build.make:79: 3rdparty/fmt/CMakeFiles/fmt.dir/src/format.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:141: 3rdparty/fmt/CMakeFiles/fmt.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- SDL_audiolib

---

Error logs: `aarch64-darwin`

SDL_audiolib
<pre>      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2365 |       FMT_MAYBE_UNUSED FMT_CONSTEXPR explicit                              \
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2366 |       operator fmt::basic_string_view&lt;char_type&gt;() const {                 \
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2367 |         return fmt::detail_exported::compile_string_to_view&lt;char_type&gt;(s); \
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2368 |       }                                                                    \
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2369 |     };                                                                     \
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2370 |     return FMT_COMPILE_STRING();                                           \
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2371 |   }()
      |   ~~~
2 warnings generated.
2 warnings and 2 errors generated.
make[2]: *** [3rdparty/fmt/CMakeFiles/fmt.dir/build.make:79: 3rdparty/fmt/CMakeFiles/fmt.dir/src/format.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:141: 3rdparty/fmt/CMakeFiles/fmt.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
