From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.27.50 -> 2.27.61
Date: Tue, 29 Jul 2025 15:42:32 +0000
Message-ID: <429384.c3133085651@nixpkgs.nixlore.dev>
In-Reply-To: <429384@nixpkgs.nixlore.dev>
References: <429384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429384#issuecomment-3133085651
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429384`

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/16600442534

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- awscli2
- awscli2.dist
- bash-my-aws
- liquidsoap

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- awscli2
- awscli2.dist
- bash-my-aws
- liquidsoap

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- awscli2
- awscli2.dist
- bash-my-aws

---

Error logs: `x86_64-darwin`

awscli2
<pre>
tests/unit/customizations/s3/test_filegenerator.py:295: PermissionError
=============================== warnings summary ===============================
tests/unit/customizations/logs/test_startlivetail.py::LiveTailKeyBindingsTest::test_ctrl_c_key_binding
  /nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/unittest/mock.py:459: RuntimeWarning: coroutine 'AsyncMockMixin._execute_mock_call' was never awaited
    instance = _safe_super(NonCallableMock, cls).__new__(new)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/unit/customizations/logs/test_startlivetail.py::LiveTailKeyBindingsTest::test_h_key_binding
  /nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/unittest/mock.py:799: RuntimeWarning: coroutine 'AsyncMockMixin._execute_mock_call' was never awaited
    def __setattr__(self, name, value):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/customizations/s3/test_filegenerator.py::TestIsSpecialFile::test_is_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/customizations/s3/test_filegenerator.py::TestThrowsWarning::test_is_special_file_warning - PermissionError: [Errno 1] Operation not permitted
====== 2 failed, 4190 passed, 1 skipped, 2 warnings in 183.61s (0:03:03) =======</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- awscli2
- awscli2.dist
- bash-my-aws

---

Error logs: `aarch64-darwin`

awscli2
<pre>
tests/unit/customizations/s3/test_filegenerator.py:295: PermissionError
=============================== warnings summary ===============================
tests/unit/customizations/logs/test_startlivetail.py::LiveTailKeyBindingsTest::test_ctrl_c_key_binding
  /nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/unittest/mock.py:459: RuntimeWarning: coroutine 'AsyncMockMixin._execute_mock_call' was never awaited
    instance = _safe_super(NonCallableMock, cls).__new__(new)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/unit/customizations/logs/test_startlivetail.py::LiveTailKeyBindingsTest::test_h_key_binding
  /nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/unittest/mock.py:799: RuntimeWarning: coroutine 'AsyncMockMixin._execute_mock_call' was never awaited
    def __setattr__(self, name, value):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/customizations/s3/test_filegenerator.py::TestIsSpecialFile::test_is_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/customizations/s3/test_filegenerator.py::TestThrowsWarning::test_is_special_file_warning - PermissionError: [Errno 1] Operation not permitted
====== 2 failed, 4190 passed, 1 skipped, 2 warnings in 130.85s (0:02:10) =======</pre>
