From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: 1.08.20121209 -> 109.6, add maintainer
Date: Mon, 06 Oct 2025 00:35:01 +0000
Message-ID: <448928.c3369572546@nixpkgs.nixlore.dev>
In-Reply-To: <448928@nixpkgs.nixlore.dev>
References: <448928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448928#issuecomment-3369572546
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448928`
Commit: [`1cc8dc267f1d1265cf53727f5f9147d3fe2dfef0`](https://github.com/NixOS/nixpkgs/commit/1cc8dc267f1d1265cf53727f5f9147d3fe2dfef0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1cc8dc267f1d1265cf53727f5f9147d3fe2dfef0..pull/448928/head))
Merge: [`8ac663a3f3ef181c71c0cb505a222e22a6a48e22`](https://github.com/NixOS/nixpkgs/commit/8ac663a3f3ef181c71c0cb505a222e22a6a48e22)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18266440568

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freedink

---
### `aarch64-linux`

  :x: 1 package failed to build:

- freedink

---

Error logs: `aarch64-linux`

freedink
<pre>In file included from IOGfxDisplay.cpp:2:
../config.h:941:5: warning: option &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;&#x27; is valid for C/ObjC but not for C++ [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-pragmas-Wpragmas8;;]
  941 |     _Pragma (&quot;GCC diagnostic ignored \&quot;-Wmissing-prototypes\&quot;&quot;) \
      |     ^~~~~~~
make[2]: *** [Makefile:2101: ImageLoader.o] Error 1
make[2]: *** Waiting for unfinished jobs....
hardness_tiles.cpp: In function &#x27;void load_hard()&#x27;:
hardness_tiles.cpp:105:16: warning: ignoring return value of &#x27;size_t fread(void*, size_t, size_t, FILE*)&#x27; declared with attribute &#x27;warn_unused_result&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  105 |           fread(&amp;hmap.htile[i].hm[x][y], 1, 1, f);
      |           ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
hardness_tiles.cpp:107:12: warning: ignoring return value of &#x27;size_t fread(void*, size_t, size_t, FILE*)&#x27; declared with attribute &#x27;warn_unused_result&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  107 |       fread(skipbuf, 2, 1, f); // reproduce memory alignment
      |       ~~~~~^~~~~~~~~~~~~~~~~~
hardness_tiles.cpp:108:12: warning: ignoring return value of &#x27;size_t fread(void*, size_t, size_t, FILE*)&#x27; declared with attribute &#x27;warn_unused_result&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  108 |       fread(skipbuf, 4, 1, f); // unused &#x27;hold&#x27; field
      |       ~~~~~^~~~~~~~~~~~~~~~~~
make[2]: Leaving directory &#x27;/build/freedink-109.6/src&#x27;
make[1]: *** [Makefile:1026: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/freedink-109.6&#x27;
make: *** [Makefile:967: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- freedink

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- freedink
