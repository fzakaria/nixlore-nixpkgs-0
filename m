From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.27.61 -> 2.28.1
Date: Sat, 02 Aug 2025 11:47:50 +0000
Message-ID: <430200.c3146456198@nixpkgs.nixlore.dev>
In-Reply-To: <430200@nixpkgs.nixlore.dev>
References: <430200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430200#issuecomment-3146456198
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430200`

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/16693182618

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
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/unit/customizations/logs/test_startlivetail.py::InteractiveUITest::test_trim_buffer
  /nix/store/lkja08jdi2n0c86xsdb96rcd3hhqcz8w-python3.13-prompt-toolkit-3.0.51/lib/python3.13/site-packages/prompt_toolkit/key_binding/key_bindings.py:278: RuntimeWarning: coroutine 'AsyncMockMixin._execute_mock_call' was never awaited
    keys = tuple(_parse_key(k) for k in keys)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/unit/customizations/s3/test_copy_params.py::TestGetObject::test_content_type
  /nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/shutil.py:1472: RuntimeWarning: coroutine 'AsyncMockMixin._execute_mock_call' was never awaited
    size = os.get_terminal_size(sys.__stdout__.fileno())
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/customizations/s3/test_filegenerator.py::TestIsSpecialFile::test_is_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/customizations/s3/test_filegenerator.py::TestThrowsWarning::test_is_special_file_warning - PermissionError: [Errno 1] Operation not permitted
====== 2 failed, 4190 passed, 1 skipped, 3 warnings in 163.51s (0:02:43) =======</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- awscli2
- awscli2.dist
- bash-my-aws

---

Error logs: `aarch64-darwin`

awscli2
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/unit/customizations/logs/test_startlivetail.py::InteractiveUITest::test_trim_buffer
  /nix/store/la93ghp7accyi0zdzq31h97wzn85hv1f-python3.13-prompt-toolkit-3.0.51/lib/python3.13/site-packages/prompt_toolkit/key_binding/key_bindings.py:278: RuntimeWarning: coroutine 'AsyncMockMixin._execute_mock_call' was never awaited
    keys = tuple(_parse_key(k) for k in keys)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/unit/customizations/s3/test_copy_params.py::TestGetObject::test_content_type
  /nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/shutil.py:1472: RuntimeWarning: coroutine 'AsyncMockMixin._execute_mock_call' was never awaited
    size = os.get_terminal_size(sys.__stdout__.fileno())
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/customizations/s3/test_filegenerator.py::TestIsSpecialFile::test_is_socket - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/customizations/s3/test_filegenerator.py::TestThrowsWarning::test_is_special_file_warning - PermissionError: [Errno 1] Operation not permitted
====== 2 failed, 4190 passed, 1 skipped, 3 warnings in 131.11s (0:02:11) =======</pre>
