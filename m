From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 3.0.5.1 -> 3.0.6
Date: Thu, 13 Nov 2025 15:22:19 +0000
Message-ID: <461221.c3528324247@nixpkgs.nixlore.dev>
In-Reply-To: <461221@nixpkgs.nixlore.dev>
References: <461221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461221#issuecomment-3528324247
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461221`
Commit: [`760c3343e64c005d38d9ad81405d5d29858626a7`](https://github.com/NixOS/nixpkgs/commit/760c3343e64c005d38d9ad81405d5d29858626a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/760c3343e64c005d38d9ad81405d5d29858626a7..pull/461221/head))
Merge: [`8e0e377d9ab51c0e87d86b3a105a48ca518f9b89`](https://github.com/NixOS/nixpkgs/commit/8e0e377d9ab51c0e87d86b3a105a48ca518f9b89)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/19334157624

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- deja-dup
- duplicity
- duplicity.dist
- duply

---

Error logs: `x86_64-linux`

duplicity
<pre>TestBackend is not made for production use!
TestBackend is not made for production use!
----------------------------- Captured stderr call -----------------------------

...command: &#x27;setsid&#x27; &#x27;-w&#x27; &#x27;python3.13&#x27; &#x27;/build/source/duplicity/__main__.py&#x27; &#x27;full&#x27; &#x27;/build/testfiles/dir1&#x27; &#x27;fortestsonly:///build/testfiles/output&#x27; &#x27;--volsize=1&#x27; &#x27;-v0&#x27; &#x27;--no-print-statistics&#x27; &#x27;--archive-dir=/build/testfiles/cache&#x27; &lt; /dev/null
...cwd: /build
...output:
...return_val: 0

...command: &#x27;setsid&#x27; &#x27;-w&#x27; &#x27;python3.13&#x27; &#x27;/build/source/duplicity/__main__.py&#x27; &#x27;restore&#x27; &#x27;fortestsonly:///build/testfiles/output&#x27; &#x27;/build/testfiles/restore_out&#x27; &#x27;-v0&#x27; &#x27;--no-print-statistics&#x27; &#x27;--archive-dir=/build/testfiles/cache&#x27; &lt; /dev/null
...cwd: /build
...output:
...return_val: 0
------------------------------ Captured log call -------------------------------
Level 8  duplicity:log.py:101 TestBackend is not made for production use!
Level 8  duplicity:log.py:101 TestBackend is not made for production use!
Level 8  duplicity:log.py:101 TestBackend is not made for production use!
=========================== short test summary info ============================
FAILED testing/functional/test_restore.py::RestoreTest::test_restore_to_nonexisting_dir - AssertionError: Lists differ: [&#x27;largefile&#x27;, &#x27;deleted_file&#x27;, &#x27;directory_to[1...
= 1 failed, 473 passed, 15 skipped, 2 deselected, 2 xfailed, 2 xpassed in 684.76s (0:11:24) =</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- deja-dup
- duplicity
- duplicity.dist
- duply

---

Error logs: `aarch64-linux`

duplicity
<pre>TestBackend is not made for production use!
TestBackend is not made for production use!
----------------------------- Captured stderr call -----------------------------

...command: &#x27;setsid&#x27; &#x27;-w&#x27; &#x27;python3.13&#x27; &#x27;/build/source/duplicity/__main__.py&#x27; &#x27;full&#x27; &#x27;/build/testfiles/dir1&#x27; &#x27;fortestsonly:///build/testfiles/output&#x27; &#x27;--volsize=1&#x27; &#x27;-v0&#x27; &#x27;--no-print-statistics&#x27; &#x27;--archive-dir=/build/testfiles/cache&#x27; &lt; /dev/null
...cwd: /build
...output:
...return_val: 0

...command: &#x27;setsid&#x27; &#x27;-w&#x27; &#x27;python3.13&#x27; &#x27;/build/source/duplicity/__main__.py&#x27; &#x27;restore&#x27; &#x27;fortestsonly:///build/testfiles/output&#x27; &#x27;/build/testfiles/restore_out&#x27; &#x27;-v0&#x27; &#x27;--no-print-statistics&#x27; &#x27;--archive-dir=/build/testfiles/cache&#x27; &lt; /dev/null
...cwd: /build
...output:
...return_val: 0
------------------------------ Captured log call -------------------------------
Level 8  duplicity:log.py:101 TestBackend is not made for production use!
Level 8  duplicity:log.py:101 TestBackend is not made for production use!
Level 8  duplicity:log.py:101 TestBackend is not made for production use!
=========================== short test summary info ============================
FAILED testing/functional/test_restore.py::RestoreTest::test_restore_to_nonexisting_dir - AssertionError: Lists differ: [&#x27;largefile&#x27;, &#x27;deleted_file&#x27;, &#x27;directory_to[1...
= 1 failed, 473 passed, 15 skipped, 2 deselected, 2 xfailed, 2 xpassed in 531.44s (0:08:51) =</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- duplicity
- duplicity.dist
- duply

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- duplicity
- duplicity.dist
- duply
