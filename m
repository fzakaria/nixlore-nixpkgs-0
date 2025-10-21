From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genmap: fix build with cmake4, mark as broken on darwin
Date: Tue, 21 Oct 2025 13:05:31 +0000
Message-ID: <454191.c3426533748@nixpkgs.nixlore.dev>
In-Reply-To: <454191@nixpkgs.nixlore.dev>
References: <454191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454191#issuecomment-3426533748
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454191`
Commit: [`1f6015f6ee0b8ab7c51988c83b7236fc79d47160`](https://github.com/NixOS/nixpkgs/commit/1f6015f6ee0b8ab7c51988c83b7236fc79d47160) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f6015f6ee0b8ab7c51988c83b7236fc79d47160..pull/454191/head))
Merge: [`a3540de876669ac8d89fd4616d29c46ed467563a`](https://github.com/NixOS/nixpkgs/commit/a3540de876669ac8d89fd4616d29c46ed467563a)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18684471373

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- genmap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- genmap

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- genmap

---

Error logs: `x86_64-darwin`

genmap
<pre>      |                                           __unary_function
/nix/store/1h3bqrd2kvj4afq9xkaxvx4skdnfbql2-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__functional/unary_function.h:46:1: note: &#x27;__unary_function&#x27; declared here
   46 | using __unary_function = __unary_function_keep_layout_base&lt;_Arg, _Result&gt;;
      | ^
In file included from /nix/build/nix-33622-205706654/source/src/genmap.cpp:5:
In file included from /nix/build/nix-33622-205706654/source/src/genmap_helper.hpp:6:
In file included from /nix/build/nix-33622-205706654/source/include/seqan/include/seqan/index.h:42:
In file included from /nix/build/nix-33622-205706654/source/include/seqan/include/seqan/pipe.h:78:
/nix/build/nix-33622-205706654/source/include/seqan/include/seqan/pipe/pool_sorter.h:42:46: error: no template named &#x27;binary_function&#x27; in namespace &#x27;std&#x27;; did you mean &#x27;__binary_function&#x27;?
   42 |     struct MergeStreamComparer : public std::binary_function &lt; PageBucket&lt;TValue&gt;,
      |                                         ~~~~~^~~~~~~~~~~~~~~
      |                                              __binary_function
/nix/store/1h3bqrd2kvj4afq9xkaxvx4skdnfbql2-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__functional/binary_function.h:49:1: note: &#x27;__binary_function&#x27; declared here
   49 | using __binary_function = __binary_function_keep_layout_base&lt;_Arg1, _Arg2, _Result&gt;;
      | ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
2 warnings and 20 errors generated.
make[2]: *** [src/CMakeFiles/genmap.dir/build.make:79: src/CMakeFiles/genmap.dir/genmap.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:146: src/CMakeFiles/genmap.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- genmap

---

Error logs: `aarch64-darwin`

genmap
<pre>      |                                           __unary_function
/nix/store/245wgmjlkq2swfkb138xh1jvb41ag8mh-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__functional/unary_function.h:46:1: note: &#x27;__unary_function&#x27; declared here
   46 | using __unary_function = __unary_function_keep_layout_base&lt;_Arg, _Result&gt;;
      | ^
In file included from /nix/build/nix-5819-3051353207/source/src/genmap.cpp:5:
In file included from /nix/build/nix-5819-3051353207/source/src/genmap_helper.hpp:6:
In file included from /nix/build/nix-5819-3051353207/source/include/seqan/include/seqan/index.h:42:
In file included from /nix/build/nix-5819-3051353207/source/include/seqan/include/seqan/pipe.h:78:
/nix/build/nix-5819-3051353207/source/include/seqan/include/seqan/pipe/pool_sorter.h:42:46: error: no template named &#x27;binary_function&#x27; in namespace &#x27;std&#x27;; did you mean &#x27;__binary_function&#x27;?
   42 |     struct MergeStreamComparer : public std::binary_function &lt; PageBucket&lt;TValue&gt;,
      |                                         ~~~~~^~~~~~~~~~~~~~~
      |                                              __binary_function
/nix/store/245wgmjlkq2swfkb138xh1jvb41ag8mh-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__functional/binary_function.h:49:1: note: &#x27;__binary_function&#x27; declared here
   49 | using __binary_function = __binary_function_keep_layout_base&lt;_Arg1, _Arg2, _Result&gt;;
      | ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
2 warnings and 20 errors generated.
make[2]: *** [src/CMakeFiles/genmap.dir/build.make:79: src/CMakeFiles/genmap.dir/genmap.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:146: src/CMakeFiles/genmap.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
