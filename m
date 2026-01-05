From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superscs: fix build with gcc 15
Date: Mon, 05 Jan 2026 04:16:38 +0000
Message-ID: <477003.c3708882071@nixpkgs.nixlore.dev>
In-Reply-To: <477003@nixpkgs.nixlore.dev>
References: <477003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477003#issuecomment-3708882071
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477003 -p superscs`
Commit: [`7c7d6ac789e8ace559bc381368604f4871e33ba5`](https://github.com/NixOS/nixpkgs/commit/7c7d6ac789e8ace559bc381368604f4871e33ba5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c7d6ac789e8ace559bc381368604f4871e33ba5..pull/477003/head))
Merge: [`8a9799493332c599f4edd6e9a742d8a907d78381`](https://github.com/NixOS/nixpkgs/commit/8a9799493332c599f4edd6e9a742d8a907d78381)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20704720359

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- superscs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- superscs

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- superscs

---

Error logs: `x86_64-darwin`

superscs
<pre>src/unit_test_util.c:43:29: error: function cannot return function type &#x27;bool&#x27; (aka &#x27;int (int *)&#x27;)
   43 | bool scs_assert_equals_float(const scs_float a, const scs_float b, const scs_float tol) {
      |                             ^
src/unit_test_util.c:47:29: error: function cannot return function type &#x27;bool&#x27; (aka &#x27;int (int *)&#x27;)
   47 | bool scs_assert_equals_array(
      |                             ^
src/unit_test_util.c:55:33: error: function cannot return function type &#x27;bool&#x27; (aka &#x27;int (int *)&#x27;)
   55 | bool scs_assert_equals_array_int(
      |                                 ^
src/unit_test_util.c:60:10: error: illegal initializer (only variables can be initialized)
   60 |     bool all_equal = 1;
      |          ^
src/unit_test_util.c:67:21: error: unknown type name &#x27;unitTest_t&#x27;
   67 | bool scs_test(const unitTest_t ut, const char* name) {
      |                     ^
src/unit_test_util.c:67:14: error: function cannot return function type &#x27;bool&#x27; (aka &#x27;int (int *)&#x27;)
   67 | bool scs_test(const unitTest_t ut, const char* name) {
      |              ^
16 errors generated.
make: *** [Makefile:59: out/obj/unit_test_util.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- superscs

---

Error logs: `aarch64-darwin`

superscs
<pre>src/unit_test_util.c:43:29: error: function cannot return function type &#x27;bool&#x27; (aka &#x27;int (int *)&#x27;)
   43 | bool scs_assert_equals_float(const scs_float a, const scs_float b, const scs_float tol) {
      |                             ^
src/unit_test_util.c:47:29: error: function cannot return function type &#x27;bool&#x27; (aka &#x27;int (int *)&#x27;)
   47 | bool scs_assert_equals_array(
      |                             ^
src/unit_test_util.c:55:33: error: function cannot return function type &#x27;bool&#x27; (aka &#x27;int (int *)&#x27;)
   55 | bool scs_assert_equals_array_int(
      |                                 ^
src/unit_test_util.c:60:10: error: illegal initializer (only variables can be initialized)
   60 |     bool all_equal = 1;
      |          ^
src/unit_test_util.c:67:21: error: unknown type name &#x27;unitTest_t&#x27;
   67 | bool scs_test(const unitTest_t ut, const char* name) {
      |                     ^
src/unit_test_util.c:67:14: error: function cannot return function type &#x27;bool&#x27; (aka &#x27;int (int *)&#x27;)
   67 | bool scs_test(const unitTest_t ut, const char* name) {
      |              ^
16 errors generated.
make: *** [Makefile:59: out/obj/unit_test_util.o] Error 1</pre>
