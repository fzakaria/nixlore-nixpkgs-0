From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmalloc: init at 0.7.4
Date: Thu, 19 Mar 2026 06:26:57 +0000
Message-ID: <500360.c4088098613@nixpkgs.nixlore.dev>
In-Reply-To: <500360@nixpkgs.nixlore.dev>
References: <500360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500360#issuecomment-4088098613
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500360`
Commit: [`d4fb01902ab9a591d67ae7c7d3f9781ab13c2892`](https://github.com/NixOS/nixpkgs/commit/d4fb01902ab9a591d67ae7c7d3f9781ab13c2892) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4fb01902ab9a591d67ae7c7d3f9781ab13c2892..pull/500360/head))
Merge: [`c5d91bd6dec3833dee949b1133734194a0b6960d`](https://github.com/NixOS/nixpkgs/commit/c5d91bd6dec3833dee949b1133734194a0b6960d)

Logs: https://github.com/tobim/nixpkgs-review-gha/actions/runs/23282590709

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- snmalloc
- snmalloc.dev

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- snmalloc
- snmalloc.dev

---

Error logs: `aarch64-linux`

snmalloc
<pre>/build/source/src/snmalloc/backend_helpers/../mem/../ds/../ds_aal/../aal/../ds_core/redblacktree.h:451:16: note: &#x27;s_indent&#x27; declared here
  451 |           char s_indent[max_depth];
      |                ^~~~~~~~
[ 51%] Linking CXX executable func-statistics-fast
[ 51%] Built target func-statistics-fast
[ 52%] Building CXX object CMakeFiles/func-teardown-fast.dir/src/test/func/teardown/teardown.cc.o
[ 52%] Linking CXX executable func-teardown-fast
[ 52%] Built target func-teardown-fast
[ 53%] Building CXX object CMakeFiles/func-thread_alloc_external-fast.dir/src/test/func/thread_alloc_external/thread_alloc_external.cc.o
cc1plus: all warnings being treated as errors
make[2]: *** [CMakeFiles/func-redblack-fast.dir/build.make:79: CMakeFiles/func-redblack-fast.dir/src/test/func/redblack/redblack.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1406: CMakeFiles/func-redblack-fast.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 53%] Linking CXX executable func-multi_threadatexit-fast
[ 53%] Built target func-multi_threadatexit-fast
[ 54%] Linking CXX executable func-thread_alloc_external-fast
[ 54%] Built target func-thread_alloc_external-fast
[ 54%] Linking CXX executable func-memory-fast
[ 54%] Built target func-memory-fast
make: *** [Makefile:146: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- snmalloc
- snmalloc.dev

---

Error logs: `x86_64-darwin`

snmalloc
<pre>cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 53 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/ymlpj1ajg53a2rblavf8zbaiwwaliv84-bash-5.3p9/bin/bash
[  0%] Building CXX object CMakeFiles/snmalloc-new-override.dir/src/snmalloc/override/new.cc.o
[  1%] Building CXX object CMakeFiles/snmallocshim.dir/src/snmalloc/override/malloc.cc.o
[  1%] Building CXX object CMakeFiles/snmallocshim-static.dir/src/snmalloc/override/malloc.cc.o
error: unknown warning option &#x27;-Werror=use-after-free&#x27; [-Werror,-Wunknown-warning-option]
error: unknown warning option &#x27;-Werror=use-after-free&#x27; [-Werror,-Wunknown-warning-option]
error: unknown warning option &#x27;-Werror=use-after-free&#x27; [-Werror,-Wunknown-warning-option]
make[2]: *** [CMakeFiles/snmallocshim.dir/build.make:79: CMakeFiles/snmallocshim.dir/src/snmalloc/override/malloc.cc.o] Error 1
make[2]: *** [CMakeFiles/snmallocshim-static.dir/build.make:79: CMakeFiles/snmallocshim-static.dir/src/snmalloc/override/malloc.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:382: CMakeFiles/snmallocshim.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:318: CMakeFiles/snmallocshim-static.dir/all] Error 2
make[2]: *** [CMakeFiles/snmalloc-new-override.dir/build.make:79: CMakeFiles/snmalloc-new-override.dir/src/snmalloc/override/new.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:350: CMakeFiles/snmalloc-new-override.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- snmalloc
- snmalloc.dev

---

Error logs: `aarch64-darwin`

snmalloc
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/3zrx6av2d1141igkcn8477cvbfqpcmcf-bash-5.3p9/bin/bash
[  0%] Building CXX object CMakeFiles/snmalloc-new-override.dir/src/snmalloc/override/new.cc.o
[  1%] Building CXX object CMakeFiles/snmallocshim-static.dir/src/snmalloc/override/malloc.cc.o
[  1%] Building CXX object CMakeFiles/snmallocshim.dir/src/snmalloc/override/malloc.cc.o
error: unknown warning option &#x27;-Werror=use-after-free&#x27; [-Werror,-Wunknown-warning-option]
error: unknown warning option &#x27;-Werror=use-after-free&#x27; [-Werror,-Wunknown-warning-option]
make[2]: *** [CMakeFiles/snmalloc-new-override.dir/build.make:79: CMakeFiles/snmalloc-new-override.dir/src/snmalloc/override/new.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:350: CMakeFiles/snmalloc-new-override.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/snmallocshim.dir/build.make:79: CMakeFiles/snmallocshim.dir/src/snmalloc/override/malloc.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:382: CMakeFiles/snmallocshim.dir/all] Error 2
error: unknown warning option &#x27;-Werror=use-after-free&#x27; [-Werror,-Wunknown-warning-option]
make[2]: *** [CMakeFiles/snmallocshim-static.dir/build.make:79: CMakeFiles/snmallocshim-static.dir/src/snmalloc/override/malloc.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[  2%] Building CXX object CMakeFiles/snmallocshim-static.dir/src/snmalloc/override/new.cc.o
error: unknown warning option &#x27;-Werror=use-after-free&#x27; [-Werror,-Wunknown-warning-option]
make[2]: *** [CMakeFiles/snmallocshim-static.dir/build.make:93: CMakeFiles/snmallocshim-static.dir/src/snmalloc/override/new.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:318: CMakeFiles/snmallocshim-static.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
