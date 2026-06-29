From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Mon, 29 Jun 2026 08:50:21 +0000
Message-ID: <535285.c4830624427@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4830624427
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 535285`
Commit: [`aeb8ca178cdb47a4c1b92a1ae8e62bc0bb57b005`](https://github.com/NixOS/nixpkgs/commit/aeb8ca178cdb47a4c1b92a1ae8e62bc0bb57b005) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aeb8ca178cdb47a4c1b92a1ae8e62bc0bb57b005..pull/535285/head))
Merge: [`571389c0552a613623521e69e1b895f9f4e94087`](https://github.com/NixOS/nixpkgs/commit/571389c0552a613623521e69e1b895f9f4e94087)

Logs: https://github.com/karlbeecken/nixpkgs-review-gha/actions/runs/28358819317

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- esphome (python313Packages.esphome)
- esphome-device-builder
- esphome-device-builder.dist
- esphome.dist (python313Packages.esphome.dist)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- esphome-device-builder
- esphome-device-builder.dist

  :white_check_mark: 2 packages built:

- esphome (python313Packages.esphome)
- esphome.dist (python313Packages.esphome.dist)

---

Error logs: `aarch64-linux`

esphome-device-builder
<pre>      ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
    File &quot;/nix/store/smwd56pl54f0pcjdspgh5vnf20c8xwsc-python3-3.13.13/lib/python3.13/shutil.py&quot;, line 674, in _rmtree_safe_fd
      if not os.path.samestat(orig_st, os.fstat(topfd)):
             ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/nix/store/wx49bqw13kg6z5cxaia4w2k2xb7yl2nz-python3.13-blockbuster-1.5.25/lib/python3.13/site-packages/blockbuster/blockbuster.py&quot;, line 109, in wrapper
      raise BlockingError(func_name)
  blockbuster.blockbuster.BlockingError: Blocking call to os.path.samestat

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

tests/e2e/slow/boards/test_create_all_boards.py: 990 warnings
  /nix/store/smwd56pl54f0pcjdspgh5vnf20c8xwsc-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=4104) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/e2e/slow/boards/test_create_all_boards.py::test_every_board_creates_a_valid_config - AssertionError: boards fail ESPHome validation:
=========== 1 failed, 5489 passed, 9 skipped, 991 warnings in 53.89s ===========</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- esphome (python313Packages.esphome)
- esphome-device-builder
- esphome-device-builder.dist
- esphome.dist (python313Packages.esphome.dist)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- esphome (python313Packages.esphome)
- esphome-device-builder
- esphome-device-builder.dist
- esphome.dist (python313Packages.esphome.dist)
