From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaldi: fix cmake 4 compatibility
Date: Thu, 23 Oct 2025 22:06:47 +0000
Message-ID: <452907.c3439406925@nixpkgs.nixlore.dev>
In-Reply-To: <452907@nixpkgs.nixlore.dev>
References: <452907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452907#issuecomment-3439406925
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452907`
Commit: [`42aeba2244d7580e157a7bec8dc59214f6c80df3`](https://github.com/NixOS/nixpkgs/commit/42aeba2244d7580e157a7bec8dc59214f6c80df3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42aeba2244d7580e157a7bec8dc59214f6c80df3..pull/452907/head))
Merge: [`6f2f11cb4f4885bf006b78f09acaaad3057d37b0`](https://github.com/NixOS/nixpkgs/commit/6f2f11cb4f4885bf006b78f09acaaad3057d37b0)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18762220311

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kaldi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kaldi

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kaldi

---

Error logs: `x86_64-darwin`

kaldi
<pre>[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst-types.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/flags.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/compat.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/mapped-file.cc.o
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/lib/fst.cc:12:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/matcher-fst.h:14:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/lookahead-matcher.h:20:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/label-reachable.h:16:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/accumulator.h:20:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/replace.h:23:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/state-table.h:15:
/nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/bi-table.h:320:31: error: no member named &#x27;s_&#x27; in &#x27;VectorHashBiTable&lt;I, T, S, FP, H, HS&gt;&#x27;
  320 |       : selector_(new S(table.s_)), fp_(new FP(*table.fp_)),
      |                         ~~~~~ ^
1 error generated.
make[2]: *** [_deps/openfst-build/src/lib/CMakeFiles/fst.dir/build.make:121: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:2957: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kaldi

---

Error logs: `aarch64-darwin`

kaldi
<pre>[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst-types.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/flags.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/compat.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/mapped-file.cc.o
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/lib/fst.cc:12:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/matcher-fst.h:14:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/lookahead-matcher.h:20:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/label-reachable.h:16:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/accumulator.h:20:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/replace.h:23:
In file included from /nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/state-table.h:15:
/nix/store/78h4f39zcv9js54af27wys7yba4vzj57-source/src/include/fst/bi-table.h:320:31: error: no member named &#x27;s_&#x27; in &#x27;VectorHashBiTable&lt;I, T, S, FP, H, HS&gt;&#x27;
  320 |       : selector_(new S(table.s_)), fp_(new FP(*table.fp_)),
      |                         ~~~~~ ^
1 error generated.
make[2]: *** [_deps/openfst-build/src/lib/CMakeFiles/fst.dir/build.make:121: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:2957: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
