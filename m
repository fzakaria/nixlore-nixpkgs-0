From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblaxjson: fix build with cmake4
Date: Tue, 21 Oct 2025 20:33:52 +0000
Message-ID: <454315.c3429459733@nixpkgs.nixlore.dev>
In-Reply-To: <454315@nixpkgs.nixlore.dev>
References: <454315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454315#issuecomment-3429459733
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454315`
Commit: [`90579cacab21c8ca8af81017afcdd31a6caa27eb`](https://github.com/NixOS/nixpkgs/commit/90579cacab21c8ca8af81017afcdd31a6caa27eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90579cacab21c8ca8af81017afcdd31a6caa27eb..pull/454315/head))
Merge: [`98ab1b4085dd40ec8d8f39c0d12754fabeec13de`](https://github.com/NixOS/nixpkgs/commit/98ab1b4085dd40ec8d8f39c0d12754fabeec13de)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18696639252

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- liblaxjson

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- liblaxjson

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- liblaxjson

---

Error logs: `x86_64-darwin`

liblaxjson
<pre>build flags: -j3 SHELL=/nix/store/r48xc0431lrq2xaxnwq6f0iwd88373cy-bash-5.3p3/bin/bash
[ 12%] Building C object CMakeFiles/laxjson.dir/src/laxjson.c.o
[ 25%] Building C object CMakeFiles/laxjson_static.dir/src/laxjson.c.o
[ 37%] Linking C shared library liblaxjson.dylib
[ 50%] Linking C static library liblaxjson.a
[ 50%] Built target laxjson_static
[ 50%] Built target laxjson
[ 62%] Building C object CMakeFiles/token_list.dir/example/token_list.c.o
[ 75%] Building C object CMakeFiles/primitives_test.dir/test/primitives.c.o
/nix/build/nix-32461-4294621323/source/example/token_list.c:53:9: error: a function declaration without a prototype is deprecated in all versions of C [-Werror,-Wstrict-prototypes]
   53 | int main() {
      |         ^
      |          void
1 error generated.
make[2]: *** [CMakeFiles/token_list.dir/build.make:79: CMakeFiles/token_list.dir/example/token_list.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:160: CMakeFiles/token_list.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 87%] Linking C executable primitives_test
[ 87%] Built target primitives_test
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- liblaxjson

---

Error logs: `aarch64-darwin`

liblaxjson
<pre>build flags: -j3 SHELL=/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash
[ 25%] Building C object CMakeFiles/laxjson_static.dir/src/laxjson.c.o
[ 25%] Building C object CMakeFiles/laxjson.dir/src/laxjson.c.o
[ 50%] Linking C shared library liblaxjson.dylib
[ 50%] Linking C static library liblaxjson.a
[ 50%] Built target laxjson_static
[ 50%] Built target laxjson
[ 75%] Building C object CMakeFiles/token_list.dir/example/token_list.c.o
[ 75%] Building C object CMakeFiles/primitives_test.dir/test/primitives.c.o
/nix/build/nix-5643-2179729919/source/example/token_list.c:53:9: error: a function declaration without a prototype is deprecated in all versions of C [-Werror,-Wstrict-prototypes]
   53 | int main() {
      |         ^
      |          void
1 error generated.
make[2]: *** [CMakeFiles/token_list.dir/build.make:79: CMakeFiles/token_list.dir/example/token_list.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:160: CMakeFiles/token_list.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 87%] Linking C executable primitives_test
[ 87%] Built target primitives_test
make: *** [Makefile:146: all] Error 2</pre>
