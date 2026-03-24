From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.nikola: fix build
Date: Tue, 24 Mar 2026 02:04:42 +0000
Message-ID: <501982.c4114874297@nixpkgs.nixlore.dev>
In-Reply-To: <501982@nixpkgs.nixlore.dev>
References: <501982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501982#issuecomment-4114874297
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501982`
Commit: [`00846883b49e01f439c1326d8a26eddad263b457`](https://github.com/NixOS/nixpkgs/commit/00846883b49e01f439c1326d8a26eddad263b457) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00846883b49e01f439c1326d8a26eddad263b457..pull/501982/head))
Merge: [`a64111c37df6bd2a609041693a8f010a488d981e`](https://github.com/NixOS/nixpkgs/commit/a64111c37df6bd2a609041693a8f010a488d981e)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/23468700628

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.nikola
- python313Packages.nikola.dist
- python314Packages.nikola
- python314Packages.nikola.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.nikola
- python313Packages.nikola.dist
- python314Packages.nikola
- python314Packages.nikola.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.nikola
- python313Packages.nikola.dist
- python314Packages.nikola
- python314Packages.nikola.dist

---

Error logs: `x86_64-darwin`

python313Packages.nikola
<pre>    File &quot;/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/lib/python3.13/weakref.py&quot;, line 57, in _cb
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
= 8 failed, 499 passed, 16 skipped, 9 deselected, 5 xfailed, 2521 warnings in 108.54s (0:01:48) =</pre>

python314Packages.nikola
<pre>/nix/store/vf6vq8k9k4bd5chycmd0y0gnxy0sf48j-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored on calling weakref callback &lt;function WeakMethod.__new__.&lt;locals&gt;._cb at 0x121964300&gt;: None

Traceback (most recent call last):
  File &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/python3.14/weakref.py&quot;, line 57, in _cb
    if self._alive:
       ^^^^^^^^^^^
AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;_alive&#x27;

  warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
/nix/store/vf6vq8k9k4bd5chycmd0y0gnxy0sf48j-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored on calling weakref callback &lt;function WeakMethod.__new__.&lt;locals&gt;._cb at 0x1205c7110&gt;: None

Traceback (most recent call last):
  File &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/python3.14/weakref.py&quot;, line 57, in _cb
    if self._alive:
       ^^^^^^^^^^^
AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;_alive&#x27;

  warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.nikola
- python313Packages.nikola.dist
- python314Packages.nikola
- python314Packages.nikola.dist

---

Error logs: `aarch64-darwin`

python313Packages.nikola
<pre>    File &quot;/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/weakref.py&quot;, line 57, in _cb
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
= 8 failed, 499 passed, 16 skipped, 9 deselected, 5 xfailed, 2521 warnings in 30.68s =</pre>

python314Packages.nikola
<pre>/nix/store/6h20p70sarz54hg3k9711sb96a7ghvnj-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored on calling weakref callback &lt;function WeakMethod.__new__.&lt;locals&gt;._cb at 0x12c0745c0&gt;: None

Traceback (most recent call last):
  File &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/python3.14/weakref.py&quot;, line 57, in _cb
    if self._alive:
       ^^^^^^^^^^^
AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;_alive&#x27;

  warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
/nix/store/6h20p70sarz54hg3k9711sb96a7ghvnj-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored on calling weakref callback &lt;function WeakMethod.__new__.&lt;locals&gt;._cb at 0x12d455fe0&gt;: None

Traceback (most recent call last):
  File &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/python3.14/weakref.py&quot;, line 57, in _cb
    if self._alive:
       ^^^^^^^^^^^
AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;_alive&#x27;

  warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))</pre>
