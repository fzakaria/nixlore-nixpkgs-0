From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Sat, 07 Mar 2026 12:15:36 +0000
Message-ID: <492576.r3908650285@nixpkgs.nixlore.dev>
In-Reply-To: <492576@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576#pullrequestreview-3908650285
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## `nixpkgs-review` result for [#492576](https://github.com/NixOS/nixpkgs/pull/492576)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492576`
Commit: [`eedf7667b780a08ad034ca0a4662da8ad82c77cb`](https://github.com/NixOS/nixpkgs/commit/eedf7667b780a08ad034ca0a4662da8ad82c77cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eedf7667b780a08ad034ca0a4662da8ad82c77cb..pull/492576/head))
Merge: [`6df841b7411d96bed5005bbba152786d8f6a28a8`](https://github.com/NixOS/nixpkgs/commit/6df841b7411d96bed5005bbba152786d8f6a28a8)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22798689048

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ibind
- python313Packages.ibind.dist
- python314Packages.ibind
- python314Packages.ibind.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ibind
- python313Packages.ibind.dist
- python314Packages.ibind
- python314Packages.ibind.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.ibind
- python314Packages.ibind.dist

  :white_check_mark: 2 packages built:

- python313Packages.ibind
- python313Packages.ibind.dist

---

Error logs: `x86_64-darwin`

python314Packages.ibind
<pre>test/unit/support/test_py_utils_u.py::TestEnsureListArgU::test_ensure_list_arg_with_missing_arg PASSED [ 86%]
test/unit/support/test_py_utils_u.py::TestEnsureListArgU::test_ensure_list_arg_with_non_list PASSED [ 88%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_in_parallel_rate_limiting PASSED [ 89%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_in_parallel_with_dict PASSED [ 90%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_in_parallel_with_list PASSED [ 92%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_with_key_exception PASSED [ 93%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_with_key_success PASSED [ 94%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_condition_met PASSED [ 96%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_condition_not_met PASSED [ 97%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_timeout FAILED [ 98%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_timeout_message PASSED [100%]

=================================== FAILURES ===================================
____________________ TestWaitUntilU.test_wait_until_timeout ____________________
test/unit/support/test_py_utils_u.py:113: in test_wait_until_timeout
    self.assertAlmostEqual(duration, timeout, delta=0.02)
E   AssertionError: 0.12160801887512207 != 0.1 within 0.02 delta (0.021608018875122065 difference)
=========================== short test summary info ============================
FAILED test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_timeout - AssertionError: 0.12160801887512207 != 0.1 within 0.02 delta (0.02160801887...
========================= 1 failed, 75 passed in 8.38s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.ibind
- python313Packages.ibind.dist
- python314Packages.ibind
- python314Packages.ibind.dist

---

Error logs: `aarch64-darwin`

python313Packages.ibind
<pre>test/unit/support/test_py_utils_u.py::TestEnsureListArgU::test_ensure_list_arg_with_missing_arg PASSED [ 86%]
test/unit/support/test_py_utils_u.py::TestEnsureListArgU::test_ensure_list_arg_with_non_list PASSED [ 88%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_in_parallel_rate_limiting PASSED [ 89%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_in_parallel_with_dict PASSED [ 90%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_in_parallel_with_list PASSED [ 92%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_with_key_exception PASSED [ 93%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_with_key_success PASSED [ 94%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_condition_met PASSED [ 96%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_condition_not_met PASSED [ 97%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_timeout FAILED [ 98%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_timeout_message PASSED [100%]

=================================== FAILURES ===================================
____________________ TestWaitUntilU.test_wait_until_timeout ____________________
test/unit/support/test_py_utils_u.py:113: in test_wait_until_timeout
    self.assertAlmostEqual(duration, timeout, delta=0.02)
E   AssertionError: 0.1793060302734375 != 0.1 within 0.02 delta (0.0793060302734375 difference)
=========================== short test summary info ============================
FAILED test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_timeout - AssertionError: 0.1793060302734375 != 0.1 within 0.02 delta (0.079306030273...
========================= 1 failed, 75 passed in 8.21s =========================</pre>

python314Packages.ibind
<pre>test/unit/support/test_py_utils_u.py::TestEnsureListArgU::test_ensure_list_arg_with_missing_arg PASSED [ 86%]
test/unit/support/test_py_utils_u.py::TestEnsureListArgU::test_ensure_list_arg_with_non_list PASSED [ 88%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_in_parallel_rate_limiting PASSED [ 89%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_in_parallel_with_dict PASSED [ 90%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_in_parallel_with_list PASSED [ 92%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_with_key_exception PASSED [ 93%]
test/unit/support/test_py_utils_u.py::TestExecuteInParallelU::test_execute_with_key_success PASSED [ 94%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_condition_met PASSED [ 96%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_condition_not_met PASSED [ 97%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_timeout FAILED [ 98%]
test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_timeout_message PASSED [100%]

=================================== FAILURES ===================================
____________________ TestWaitUntilU.test_wait_until_timeout ____________________
test/unit/support/test_py_utils_u.py:113: in test_wait_until_timeout
    self.assertAlmostEqual(duration, timeout, delta=0.02)
E   AssertionError: 0.18353509902954102 != 0.1 within 0.02 delta (0.08353509902954101 difference)
=========================== short test summary info ============================
FAILED test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_timeout - AssertionError: 0.18353509902954102 != 0.1 within 0.02 delta (0.08353509902...
========================= 1 failed, 75 passed in 8.47s =========================</pre>
