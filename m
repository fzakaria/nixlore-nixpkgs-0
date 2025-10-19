From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckx: fix build with cmake4
Date: Sun, 19 Oct 2025 12:02:54 +0000
Message-ID: <453510.c3419610917@nixpkgs.nixlore.dev>
In-Reply-To: <453510@nixpkgs.nixlore.dev>
References: <453510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453510#issuecomment-3419610917
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453510`
Commit: [`8a44a2742892f36f1661347e1c704f571c7d34f5`](https://github.com/NixOS/nixpkgs/commit/8a44a2742892f36f1661347e1c704f571c7d34f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a44a2742892f36f1661347e1c704f571c7d34f5..pull/453510/head))
Merge: [`572eea3ff8963f7eca71c4f7c4a2049cb9a271ed`](https://github.com/NixOS/nixpkgs/commit/572eea3ff8963f7eca71c4f7c4a2049cb9a271ed)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18629993409

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gpt4all-cuda

  :white_check_mark: 2 packages built:

- duckx
- gpt4all

---

Error logs: `x86_64-linux`

gpt4all-cuda
<pre>[ 27%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxdocpropsapp.cpp.o
53 errors detected in the compilation of &quot;/build/source/gpt4all-backend/deps/llama.cpp-mainline/ggml/src/ggml-cuda/arange.cu&quot;.
make[2]: *** [llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/build.make:171: llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml-cuda/arange.cu.o] Error 2
[ 27%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxmediafile.cpp.o
[ 27%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxstyles.cpp.o
make[1]: *** [CMakeFiles/Makefile2:1663: llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/all] Error 2
[ 27%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxzipwriter.cpp.o
[ 28%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxcellformula.cpp.o
[ 28%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxcolor.cpp.o
[ 28%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxdocpropscore.cpp.o
[ 29%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxnumformatparser.cpp.o
[ 29%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxtheme.cpp.o
[ 29%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxcelllocation.cpp.o
[ 29%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxconditionalformatting.cpp.o
[ 30%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxdocument.cpp.o
[ 30%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxrelationships.cpp.o
[ 30%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxutility.cpp.o
[ 30%] Linking CXX static library libQXlsxQt6.a
[ 30%] Built target QXlsx
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gpt4all-cuda

  :white_check_mark: 2 packages built:

- duckx
- gpt4all

---

Error logs: `aarch64-linux`

gpt4all-cuda
<pre>   ^

/nix/store/r1y0h2n9072avjap9iq5brz9z7mahpr9-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(705): error: identifier &quot;__is_nothrow_new_constructible&quot; is undefined
   noexcept(__is_nothrow_new_constructible&lt;_Up, _Args...&gt;)
            ^

/nix/store/r1y0h2n9072avjap9iq5brz9z7mahpr9-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(705): error: type name is not allowed
   noexcept(__is_nothrow_new_constructible&lt;_Up, _Args...&gt;)
                                           ^

/nix/store/r1y0h2n9072avjap9iq5brz9z7mahpr9-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(705): error: expected a &quot;)&quot;
   noexcept(__is_nothrow_new_constructible&lt;_Up, _Args...&gt;)
                                              ^

53 errors detected in the compilation of &quot;/build/source/gpt4all-backend/deps/llama.cpp-mainline/ggml/src/ggml-cuda/arange.cu&quot;.
make[2]: *** [llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/build.make:171: llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml-cuda/arange.cu.o] Error 2
[ 21%] Linking CXX static library libSingleApplication.a
[ 21%] Built target SingleApplication
make[1]: *** [CMakeFiles/Makefile2:1663: llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- duckx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- duckx
