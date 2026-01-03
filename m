From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amber-lang: 0.4.0-alpha -> 0.5.1-alpha
Date: Sat, 03 Jan 2026 04:38:25 +0000
Message-ID: <476414.c3706691264@nixpkgs.nixlore.dev>
In-Reply-To: <476414@nixpkgs.nixlore.dev>
References: <476414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476414#issuecomment-3706691264
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476414`
Commit: [`493866c51c17f4afb986840fa0669fbed961b4d1`](https://github.com/NixOS/nixpkgs/commit/493866c51c17f4afb986840fa0669fbed961b4d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/493866c51c17f4afb986840fa0669fbed961b4d1..pull/476414/head))
Merge: [`666c4ada975effca62f44dc0bb92b940832dda7c`](https://github.com/NixOS/nixpkgs/commit/666c4ada975effca62f44dc0bb92b940832dda7c)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20672188883

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amber-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amber-lang

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- amber-lang

---

Error logs: `x86_64-darwin`

amber-lang
<pre>Diff &lt; left / right &gt; :
 z
 ccc
 E
 abc[123]def
&lt;aeon aeons ### eons
&gt;aeon aeons eon eons
 #path#to#file.txt
 Succeeded

failures:
    tests::stdlib::test_stdlib_src_tests_stdlib_text_replace_regex_basic_ab
    tests::stdlib::test_stdlib_src_tests_stdlib_text_replace_regex_ext_ab

test result: FAILED. 372 passed; 2 failed; 0 ignored; 0 measured; 1 filtered out; finished in 53.57s

error: test failed, to rerun pass `--bin amber`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- amber-lang

---

Error logs: `aarch64-darwin`

amber-lang
<pre>Diff &lt; left / right &gt; :
 z
 ccc
 E
 abc[123]def
&lt;aeon aeons ### eons
&gt;aeon aeons eon eons
 #path#to#file.txt
 Succeeded

failures:
    tests::stdlib::test_stdlib_src_tests_stdlib_text_replace_regex_basic_ab
    tests::stdlib::test_stdlib_src_tests_stdlib_text_replace_regex_ext_ab

test result: FAILED. 372 passed; 2 failed; 0 ignored; 0 measured; 1 filtered out; finished in 7.44s

error: test failed, to rerun pass `--bin amber`</pre>
