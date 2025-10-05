From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: 1.08.20121209 -> 109.6, add maintainer
Date: Sun, 05 Oct 2025 19:44:14 +0000
Message-ID: <448928.c3369281155@nixpkgs.nixlore.dev>
In-Reply-To: <448928@nixpkgs.nixlore.dev>
References: <448928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448928#issuecomment-3369281155
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448928`
Commit: [`0f83e889b12ac21e3ae44926efde70eeb5d1681b`](https://github.com/NixOS/nixpkgs/commit/0f83e889b12ac21e3ae44926efde70eeb5d1681b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f83e889b12ac21e3ae44926efde70eeb5d1681b..pull/448928/head))
Merge: [`bcb4009046af49df101380fe21c0e22215151b01`](https://github.com/NixOS/nixpkgs/commit/bcb4009046af49df101380fe21c0e22215151b01)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18263409555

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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
