From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wv2: fix build with cmake4
Date: Sat, 25 Oct 2025 12:35:02 +0000
Message-ID: <455520.c3446653337@nixpkgs.nixlore.dev>
In-Reply-To: <455520@nixpkgs.nixlore.dev>
References: <455520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455520#issuecomment-3446653337
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455520`
Commit: [`152540fd0746da708cba8aa302dc01d668cd662f`](https://github.com/NixOS/nixpkgs/commit/152540fd0746da708cba8aa302dc01d668cd662f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/152540fd0746da708cba8aa302dc01d668cd662f..pull/455520/head))
Merge: [`21f96bfe900b21bda4a87d1054559b91500554a4`](https://github.com/NixOS/nixpkgs/commit/21f96bfe900b21bda4a87d1054559b91500554a4)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18803048366

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wv2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wv2

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wv2

---

Error logs: `x86_64-darwin`

wv2
<pre>-- Found LIBGSF: /nix/store/8zq1xqzwiiglxb0dvcl6qcy428nfhqid-libgsf-1.14.53/lib/libgsf-1.dylib
-- Performing Test ICONV_SECOND_ARGUMENT_IS_CONST
-- Performing Test ICONV_SECOND_ARGUMENT_IS_CONST - Failed
-- Found Iconv: /nix/store/y4hsmfdkkr9fk51p0gk57hwvvsg32ijm-libiconv-109/lib/libiconv.dylib
-- Found ZLIB: /nix/store/yjxlzincrhac0fvc5dy2j0nbg0lqhqhp-zlib-1.3.1/lib/libz.dylib (found version &quot;1.3.1&quot;)
-- Looking for sys/iconv.h
-- Looking for sys/iconv.h - not found
-- wv2 depends on a modern iconv installation, supporting UNICODELITTLE and
-- UNICODEBIG. The detected iconv version doesn&#x27;t support these conversions.
--
-- Please get a new libiconv from http://www.gnu.org/software/libiconv/
-- You might want to install the library to some alternative directory, in
-- order not to overwrite your current installation. Please use the options
-- -DICONV_INCLUDE_DIR=DIR and -DICONV_LIBRARIES=DIR to specify the location.
--
CMake Error at CMakeLists.txt:73 (MESSAGE):
  * * * No iconv support - unable to continue.  * * *

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wv2

---

Error logs: `aarch64-darwin`

wv2
<pre>-- Found LIBGSF: /nix/store/0v5lay2snl1y1l95iyahqws5am6ym013-libgsf-1.14.53/lib/libgsf-1.dylib
-- Performing Test ICONV_SECOND_ARGUMENT_IS_CONST
-- Performing Test ICONV_SECOND_ARGUMENT_IS_CONST - Failed
-- Found Iconv: /nix/store/f6dybgh0x0kcp1g7vp426vb495c7mwa8-libiconv-109/lib/libiconv.dylib
-- Found ZLIB: /nix/store/jyq4rjvwky8v61zi1s8j3ibzhgizccfr-zlib-1.3.1/lib/libz.dylib (found version &quot;1.3.1&quot;)
-- Looking for sys/iconv.h
-- Looking for sys/iconv.h - not found
-- wv2 depends on a modern iconv installation, supporting UNICODELITTLE and
-- UNICODEBIG. The detected iconv version doesn&#x27;t support these conversions.
--
-- Please get a new libiconv from http://www.gnu.org/software/libiconv/
-- You might want to install the library to some alternative directory, in
-- order not to overwrite your current installation. Please use the options
-- -DICONV_INCLUDE_DIR=DIR and -DICONV_LIBRARIES=DIR to specify the location.
--
CMake Error at CMakeLists.txt:73 (MESSAGE):
  * * * No iconv support - unable to continue.  * * *

-- Configuring incomplete, errors occurred!</pre>
