From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modest: init at 0-unstable-2021-08-03
Date: Thu, 20 Nov 2025 20:13:57 +0000
Message-ID: <462886.c3559864915@nixpkgs.nixlore.dev>
In-Reply-To: <462886@nixpkgs.nixlore.dev>
References: <462886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462886#issuecomment-3559864915
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462886`
Commit: `32eb45b7574d2e36010d5aaaf526e4a357b6291f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- modest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- modest

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- modest

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- modest

---

Error logs: `x86_64-darwin`

modest
<pre>[ 90%] Building C object CMakeFiles/modest_shared.dir/source/myurl/parser_end.c.o
[ 90%] Building C object CMakeFiles/modest_static.dir/source/myurl/parser_end.c.o
[ 92%] Building C object CMakeFiles/modest_static.dir/source/myurl/path.c.o
[ 92%] Building C object CMakeFiles/modest_shared.dir/source/myurl/path.c.o
[ 92%] Building C object CMakeFiles/modest_shared.dir/source/myurl/punycode.c.o
[ 92%] Building C object CMakeFiles/modest_static.dir/source/myurl/punycode.c.o
/nix/var/nix/builds/nix-15041-164216386/source/source/myurl/punycode.c:/nix/var/nix/builds/nix-15041-164216386/source/source/myurl/punycode.c26::12:26:12 : error: error: variable &#x27;cp_count&#x27; set but not used [-Werror,-Wunused-but-set-variable]variable &#x27;cp_count&#x27; set but not used [-Werror,-Wunused-but-set-variable]

      2626 |     size_t  | cp_count = 0 ;
      |            ^
  size_t cp_count = 0;
      |            ^
1 error1 generated error generated.
.
make[2]: *** [CMakeFiles/modest_static.dir/build.make:1857: CMakeFiles/modest_static.dir/source/myurl/punycode.c.o] Error 1
make[2]: *** [CMakeFiles/modest_shared.dir/build.make:1857: CMakeFiles/modest_shared.dir/source/myurl/punycode.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/modest_shared.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/modest_static.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

modest
<pre>[ 90%] Building C object CMakeFiles/modest_static.dir/source/myurl/parser_end.c.o
[ 90%] Building C object CMakeFiles/modest_shared.dir/source/myurl/parser_end.c.o
[ 92%] Building C object CMakeFiles/modest_static.dir/source/myurl/path.c.o
[ 92%] Building C object CMakeFiles/modest_shared.dir/source/myurl/path.c.o
[ 92%] Building C object CMakeFiles/modest_shared.dir/source/myurl/punycode.c.o
[ 92%] Building C object CMakeFiles/modest_static.dir/source/myurl/punycode.c.o
/nix/var/nix/builds/nix-18742-922652832/source/source/myurl/punycode.c/nix/var/nix/builds/nix-18742-922652832/source/source/myurl/punycode.c::2626::1212::  error: error: variable &#x27;cp_count&#x27; set but not used [-Werror,-Wunused-but-set-variable]
variable &#x27;cp_count&#x27; set but not used [-Werror,-Wunused-but-set-variable]
      26 |    26 |     size siz_et cp__tc ocupn_tc o=u nt0 =;
0      | ;           ^

      |            ^
11 error error generated generated.
.
make[2]: *** [CMakeFiles/modest_static.dir/build.make:1857: CMakeFiles/modest_static.dir/source/myurl/punycode.c.o] Error 1
make[2]: *** [CMakeFiles/modest_shared.dir/build.make:1857: CMakeFiles/modest_shared.dir/source/myurl/punycode.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/modest_static.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/modest_shared.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
