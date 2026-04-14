From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 26Q1 -> 26Q2
Date: Tue, 14 Apr 2026 11:31:17 +0000
Message-ID: <509411.c4243530682@nixpkgs.nixlore.dev>
In-Reply-To: <509411@nixpkgs.nixlore.dev>
References: <509411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509411#issuecomment-4243530682
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509411`
Commit: [`b8b304e91e8c6df49e5adfc178fa9ebad383bbd8`](https://github.com/NixOS/nixpkgs/commit/b8b304e91e8c6df49e5adfc178fa9ebad383bbd8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8b304e91e8c6df49e5adfc178fa9ebad383bbd8..pull/509411/head))
Merge: [`b4b436dabccbf7253f08d072cb695493f0f57c22`](https://github.com/NixOS/nixpkgs/commit/b4b436dabccbf7253f08d072cb695493f0f57c22)

Logs: https://github.com/gonsolo/nixpkgs-review-gha/actions/runs/24391243112

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- librelane
- librelane.dist
- openroad

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- librelane
- librelane.dist
- openroad

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openroad

---

Error logs: `aarch64-darwin`

openroad
<pre>      |                                                       ^
1 warning generated.
In file included from /nix/build/nix-3008-25917716/source/src/odb/src/db/unfoldedModel.cpp:4:
/nix/build/nix-3008-25917716/source/src/odb/include/odb/unfoldedModel.h:122:16: warning: private field &#x27;logger_&#x27; is not used [-Wunused-private-field]
  122 |   utl::Logger* logger_;
      |                ^
1 warning generated.
/nix/build/nix-3008-25917716/source/src/sta/util/StringUtil.cc:59:25: error: &#x27;from_chars&#x27; is unavailable: introduced in macOS 26.0
   59 |   auto [ptr, ec] = std::from_chars(str.data(), str.data() + str.size(), value);
      |                         ^
/nix/store/gas29mwgqh0i3d4083ygl9b65sll1yil-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1/__charconv/from_chars_floating_point.h:58:1: note: &#x27;from_chars&#x27; has been explicitly marked unavailable here
   58 | from_chars(const char* __first, const char* __last, float&amp; __value, chars_format __fmt = chars_format::general) {
      | ^
1 error generated.
make[2]: *** [src/sta/CMakeFiles/OpenSTA.dir/build.make:2024: src/sta/CMakeFiles/OpenSTA.dir/util/StringUtil.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:4475: src/sta/CMakeFiles/OpenSTA.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 13%] Built target db
[ 62%] Built target libabc
make: *** [Makefile:136: all] Error 2</pre>
