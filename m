From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: 5.4.11 -> 5.4.12
Date: Fri, 01 Aug 2025 09:40:05 +0000
Message-ID: <427488.c3143913979@nixpkgs.nixlore.dev>
In-Reply-To: <427488@nixpkgs.nixlore.dev>
References: <427488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427488#issuecomment-3143913979
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427488`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16670991588

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 13 packages built:

- noseyparker
- python312Packages.pyperscan
- python312Packages.pyperscan.dist
- python313Packages.pyperscan
- python313Packages.pyperscan.dist
- rspamd
- rspamd-trainer
- rspamd-trainer.dist
- secretscanner
- suricata
- unblob
- unblob.dist
- vectorscan

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 13 packages built:

- noseyparker
- python312Packages.pyperscan
- python312Packages.pyperscan.dist
- python313Packages.pyperscan
- python313Packages.pyperscan.dist
- rspamd
- rspamd-trainer
- rspamd-trainer.dist
- secretscanner
- suricata
- unblob
- unblob.dist
- vectorscan

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- unblob
- unblob.dist

  :white_check_mark: 6 packages built:

- noseyparker
- python312Packages.pyperscan
- python312Packages.pyperscan.dist
- python313Packages.pyperscan
- python313Packages.pyperscan.dist
- vectorscan

---

Error logs: `x86_64-darwin`

unblob
<pre>                    ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/multiprocessing/connection.py", line 464, in __init__
    self._listener = SocketListener(address, family, backlog)
                     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/multiprocessing/connection.py", line 608, in __init__
    self._socket.bind(address)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted
=============================== warnings summary ===============================
tests/test_handlers.py: 1552 warnings
  /nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=46289) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_pool.py::test_multipool[1] - EOFError
FAILED tests/test_pool.py::test_multipool[2] - EOFError
FAILED tests/test_pool.py::test_multipool[3] - EOFError
FAILED tests/test_pool.py::test_multipool[4] - EOFError
= 4 failed, 939 passed, 6 skipped, 1 deselected, 1552 warnings in 126.83s (0:02:06) =</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- unblob
- unblob.dist

  :white_check_mark: 6 packages built:

- noseyparker
- python312Packages.pyperscan
- python312Packages.pyperscan.dist
- python313Packages.pyperscan
- python313Packages.pyperscan.dist
- vectorscan

---

Error logs: `aarch64-darwin`

unblob
<pre>                    ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/multiprocessing/connection.py", line 464, in __init__
    self._listener = SocketListener(address, family, backlog)
                     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/multiprocessing/connection.py", line 608, in __init__
    self._socket.bind(address)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted
=============================== warnings summary ===============================
tests/test_handlers.py: 1164 warnings
  /nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=19329) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_pool.py::test_multipool[1] - EOFError
FAILED tests/test_pool.py::test_multipool[2] - EOFError
FAILED tests/test_pool.py::test_multipool[3] - EOFError
FAILED tests/test_pool.py::test_multipool[4] - EOFError
==== 4 failed, 939 passed, 6 skipped, 1 deselected, 1164 warnings in 54.14s ====</pre>
