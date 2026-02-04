From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncons: fixed -W option to fix build
Date: Wed, 04 Feb 2026 09:13:16 +0000
Message-ID: <486840.c3846242594@nixpkgs.nixlore.dev>
In-Reply-To: <486840@nixpkgs.nixlore.dev>
References: <486840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486840#issuecomment-3846242594
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486840`
Commit: [`fb728bdb101200dd2ccb275830625e3684f05af1`](https://github.com/NixOS/nixpkgs/commit/fb728bdb101200dd2ccb275830625e3684f05af1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb728bdb101200dd2ccb275830625e3684f05af1..pull/486840/head))
Merge: [`c8f1f9bbb7d6d9275ef842ff5e622f03cef35e60`](https://github.com/NixOS/nixpkgs/commit/c8f1f9bbb7d6d9275ef842ff5e622f03cef35e60)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/21664100137

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- bt-migrate
- irods
- irods-icommands
- jsoncons

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- bt-migrate
- irods
- irods-icommands
- jsoncons

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- bt-migrate
- jsoncons

---

Error logs: `x86_64-darwin`

jsoncons
<pre>
-- Build files have been written to: /nix/build/nix-4399-2624756874/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 52 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash
[  0%] Building CXX object test/CMakeFiles/unit_tests.dir/bson/src/bson_cursor_tests.cpp.o
[  1%] Building CXX object test/CMakeFiles/unit_tests.dir/bson/src/bson_decimal128_tests.cpp.o
[  2%] Building CXX object test/CMakeFiles/unit_tests.dir/bson/src/bson_encoder_tests.cpp.o
error: error: unknown warning option &#x27;-Werror=maybe-uninitialized&#x27;; did you mean &#x27;-Werror=uninitialized&#x27;? [-Werror,-Wunknown-warning-option]
unknown warning option &#x27;-Werror=maybe-uninitialized&#x27;; did you mean &#x27;-Werror=uninitialized&#x27;? [-Werror,-Wunknown-warning-option]
make[2]: *** [test/CMakeFiles/unit_tests.dir/build.make:79: test/CMakeFiles/unit_tests.dir/bson/src/bson_cursor_tests.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [test/CMakeFiles/unit_tests.dir/build.make:93: test/CMakeFiles/unit_tests.dir/bson/src/bson_decimal128_tests.cpp.o] Error 1
error: unknown warning option &#x27;-Werror=maybe-uninitialized&#x27;; did you mean &#x27;-Werror=uninitialized&#x27;? [-Werror,-Wunknown-warning-option]
make[2]: *** [test/CMakeFiles/unit_tests.dir/build.make:107: test/CMakeFiles/unit_tests.dir/bson/src/bson_encoder_tests.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:106: test/CMakeFiles/unit_tests.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- bt-migrate
- jsoncons

---

Error logs: `aarch64-darwin`

jsoncons
<pre>

-- Build files have been written to: /nix/build/nix-4709-4002533475/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash
[  1%] Building CXX object test/CMakeFiles/unit_tests.dir/bson/src/bson_decimal128_tests.cpp.o
[  1%] Building CXX object test/CMakeFiles/unit_tests.dir/bson/src/bson_cursor_tests.cpp.o
[  2%] Building CXX object test/CMakeFiles/unit_tests.dir/bson/src/bson_encoder_tests.cpp.o
error: unknown warning option &#x27;-Werror=maybe-uninitialized&#x27;; did you mean &#x27;-Werror=uninitialized&#x27;? [-Werror,-Wunknown-warning-option]
error: unknown warning option &#x27;-Werror=maybe-uninitialized&#x27;; did you mean &#x27;-Werror=uninitialized&#x27;? [-Werror,-Wunknown-warning-option]
error: unknown warning option &#x27;-Werror=maybe-uninitialized&#x27;; did you mean &#x27;-Werror=uninitialized&#x27;? [-Werror,-Wunknown-warning-option]
make[2]: *** [test/CMakeFiles/unit_tests.dir/build.make:93: test/CMakeFiles/unit_tests.dir/bson/src/bson_decimal128_tests.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [test/CMakeFiles/unit_tests.dir/build.make:107: test/CMakeFiles/unit_tests.dir/bson/src/bson_encoder_tests.cpp.o] Error 1
make[2]: *** [test/CMakeFiles/unit_tests.dir/build.make:79: test/CMakeFiles/unit_tests.dir/bson/src/bson_cursor_tests.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:106: test/CMakeFiles/unit_tests.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
