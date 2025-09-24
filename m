From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yapsy: 1.12.2-unstable-2023-03-29 -> 1.12.2-unstable-2023-03-28 (not a downgrade)
Date: Wed, 24 Sep 2025 00:57:03 +0000
Message-ID: <445673.c3326044820@nixpkgs.nixlore.dev>
In-Reply-To: <445673@nixpkgs.nixlore.dev>
References: <445673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445673#issuecomment-3326044820
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445673`
Commit: [`6010a7a6a92dbd15004b4c39ffad869f4295d2ee`](https://github.com/NixOS/nixpkgs/commit/6010a7a6a92dbd15004b4c39ffad869f4295d2ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6010a7a6a92dbd15004b4c39ffad869f4295d2ee..pull/445673/head))
Merge: [`4728efc1f65a48865f8c12fd60ef061a7502a578`](https://github.com/NixOS/nixpkgs/commit/4728efc1f65a48865f8c12fd60ef061a7502a578)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17962773908

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- gradience
- python312Packages.nikola
- python312Packages.nikola.dist
- python312Packages.yapsy
- python312Packages.yapsy.dist
- python313Packages.nikola
- python313Packages.nikola.dist
- python313Packages.yapsy
- python313Packages.yapsy.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- gradience
- python312Packages.nikola
- python312Packages.nikola.dist
- python312Packages.yapsy
- python312Packages.yapsy.dist
- python313Packages.nikola
- python313Packages.nikola.dist
- python313Packages.yapsy
- python313Packages.yapsy.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- gradience
- python312Packages.nikola
- python312Packages.nikola.dist
- python313Packages.nikola
- python313Packages.nikola.dist

  :white_check_mark: 4 packages built:

- python312Packages.yapsy
- python312Packages.yapsy.dist
- python313Packages.yapsy
- python313Packages.yapsy.dist

---

Error logs: `x86_64-darwin`

python312Packages.nikola
<pre>    File &quot;/nix/store/b6v9c1s74p34vlvhi9yafjyq728wjyqp-python3-3.12.11/lib/python3.12/weakref.py&quot;, line 57, in _cb
      if self._alive:
         ^^^^^^^^^^^
  AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;_alive&#x27;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integration/test_dev_server_auto.py::test_serves_root_dir[https://example.org] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_auto.py::test_serves_root_dir[https://example.org:1234/blog] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_auto.py::test_serves_root_dir[https://example.org:3456/blog/] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_auto.py::test_serves_root_dir[http://example.org/deep/down/a/rabbit/hole] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_serve.py::test_serves_root_dir[https://example.org] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_serve.py::test_serves_root_dir[https://example.org:1234/blog] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_serve.py::test_serves_root_dir[https://example.org:3456/blog/] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_serve.py::test_serves_root_dir[http://example.org/deep/down/a/rabbit/hole] - PermissionError: [Errno 1] Operation not permitted
= 8 failed, 499 passed, 16 skipped, 9 deselected, 5 xfailed, 216 warnings in 132.05s (0:02:12) =</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- gradience
- python312Packages.nikola
- python312Packages.nikola.dist
- python313Packages.nikola
- python313Packages.nikola.dist

  :white_check_mark: 4 packages built:

- python312Packages.yapsy
- python312Packages.yapsy.dist
- python313Packages.yapsy
- python313Packages.yapsy.dist

---

Error logs: `aarch64-darwin`

python312Packages.nikola
<pre>    File &quot;/nix/store/y6hx9cmhnnypdwqy8i5knrzk9lx88mwv-python3-3.12.11/lib/python3.12/weakref.py&quot;, line 57, in _cb
      if self._alive:
         ^^^^^^^^^^^
  AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;_alive&#x27;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integration/test_dev_server_auto.py::test_serves_root_dir[https://example.org] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_auto.py::test_serves_root_dir[https://example.org:1234/blog] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_auto.py::test_serves_root_dir[https://example.org:3456/blog/] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_auto.py::test_serves_root_dir[http://example.org/deep/down/a/rabbit/hole] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_serve.py::test_serves_root_dir[https://example.org] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_serve.py::test_serves_root_dir[https://example.org:1234/blog] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_serve.py::test_serves_root_dir[https://example.org:3456/blog/] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/integration/test_dev_server_serve.py::test_serves_root_dir[http://example.org/deep/down/a/rabbit/hole] - PermissionError: [Errno 1] Operation not permitted
= 8 failed, 499 passed, 16 skipped, 9 deselected, 5 xfailed, 216 warnings in 33.06s =</pre>
