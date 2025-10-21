From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenmus: fix build issue due to cmake 4
Date: Tue, 21 Oct 2025 01:25:56 +0000
Message-ID: <454044.c3424317974@nixpkgs.nixlore.dev>
In-Reply-To: <454044@nixpkgs.nixlore.dev>
References: <454044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454044#issuecomment-3424317974
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454044`
Commit: [`f0553e3f118ebb8cec9cf906c9d234218b9c3181`](https://github.com/NixOS/nixpkgs/commit/f0553e3f118ebb8cec9cf906c9d234218b9c3181) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0553e3f118ebb8cec9cf906c9d234218b9c3181..pull/454044/head))
Merge: [`c9c44ffa19e1062c385c6cf2c1b262763ee35c4a`](https://github.com/NixOS/nixpkgs/commit/c9c44ffa19e1062c385c6cf2c1b262763ee35c4a)

Logs: https://github.com/andrewzah/nixpkgs-review-gha/actions/runs/18669628632

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lenmus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lenmus

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- lenmus

---

Error logs: `x86_64-darwin`

lenmus
<pre> 4263 |     bool fErrors = false;
      |          ^
[ 95%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/parser/mnx/lomse_mnx_compiler.cpp.o
1 warning generated.
[ 95%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/platform/lomse_linux.cpp.o
[ 96%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_bitmap_drawer.cpp.o
[ 96%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_calligrapher.cpp.o
[ 96%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_freetype.cpp.o
[ 97%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_storage.cpp.o
/nix/build/nix-21639-1813950762/source/lomse/trunk/src/render/lomse_font_freetype.cpp:140:14: warning: variable &#x27;len&#x27; set but not used [-Wunused-but-set-variable]
  140 |     unsigned len = 0;
      |              ^
/nix/build/nix-21639-1813950762/source/lomse/trunk/src/render/lomse_font_freetype.cpp:203:31: error: assigning to &#x27;char *&#x27; from &#x27;unsigned char *&#x27; converts between pointers to integer types where one is of the unique plain &#x27;char&#x27; type and the other is not
  203 |         tags  = outline.tags  + first;
      |                 ~~~~~~~~~~~~~~^~~~~~~
1 warning and 1 error generated.
make[2]: *** [CMakeFiles/lenmus.dir/build.make:3313: CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_freetype.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:155: CMakeFiles/lenmus.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- lenmus

---

Error logs: `aarch64-darwin`

lenmus
<pre> 4263 |     bool fErrors = false;
      |          ^
[ 95%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/parser/mnx/lomse_mnx_compiler.cpp.o
[ 95%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/platform/lomse_linux.cpp.o
1 warning generated.
[ 96%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_bitmap_drawer.cpp.o
[ 96%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_calligrapher.cpp.o
[ 96%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_freetype.cpp.o
[ 97%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_storage.cpp.o
/nix/build/nix-8937-1523314842/source/lomse/trunk/src/render/lomse_font_freetype.cpp:140:14: warning: variable &#x27;len&#x27; set but not used [-Wunused-but-set-variable]
  140 |     unsigned len = 0;
      |              ^
/nix/build/nix-8937-1523314842/source/lomse/trunk/src/render/lomse_font_freetype.cpp:203:31: error: assigning to &#x27;char *&#x27; from &#x27;unsigned char *&#x27; converts between pointers to integer types where one is of the unique plain &#x27;char&#x27; type and the other is not
  203 |         tags  = outline.tags  + first;
      |                 ~~~~~~~~~~~~~~^~~~~~~
1 warning and 1 error generated.
make[2]: *** [CMakeFiles/lenmus.dir/build.make:3313: CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_freetype.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:155: CMakeFiles/lenmus.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
