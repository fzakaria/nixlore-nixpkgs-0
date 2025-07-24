From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.beanquery: 0.1.0-unstable-2025-01-10 -> 0.2.0, fava: 1.30.1 -> 1.30.5
Date: Thu, 24 Jul 2025 16:21:20 +0000
Message-ID: <427977.c3114084611@nixpkgs.nixlore.dev>
In-Reply-To: <427977@nixpkgs.nixlore.dev>
References: <427977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427977#issuecomment-3114084611
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427977`

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/16502191073

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- beanquery (python313Packages.beanquery)
- beanquery.dist (python313Packages.beanquery.dist)
- fava
- fava.dist
- python312Packages.beanquery
- python312Packages.beanquery.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- beanquery (python313Packages.beanquery)
- beanquery.dist (python313Packages.beanquery.dist)
- fava
- fava.dist
- python312Packages.beanquery
- python312Packages.beanquery.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- fava
- fava.dist

  :white_check_mark: 4 packages built:

- beanquery (python313Packages.beanquery)
- beanquery.dist (python313Packages.beanquery.dist)
- python312Packages.beanquery
- python312Packages.beanquery.dist

---

Error logs: `x86_64-darwin`

fava
<pre>        with watcher:
            watcher.update([watcher_paths.file1], [])

            watcher_paths.file1.unlink()
>           assert _watcher_poll_check(watcher)
E           assert False
E            +  where False = _watcher_poll_check(<fava.core.watcher.WatchfilesWatcher object at 0x111ac4e10>)

tests/test_core_watcher.py:133: AssertionError
=============================== warnings summary ===============================
tests/test_cli.py:69
  /nix/build/nix-build-fava-1.30.5.drv-5371-3115975917/fava-frontend-1.30.5/tests/test_cli.py:69: PytestUnknownMarkWarning: Unknown pytest.mark.no_cover - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.no_cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_core_watcher.py::test_watchfiles_watcher - assert False
FAILED tests/test_core_watcher.py::test_watchfiles_watcher_recognises_change_to_previously_deleted_file - assert False
ERROR tests/test_cli.py::test_cli - PermissionError: [Errno 1] Operation not permitted
======== 2 failed, 452 passed, 2 skipped, 1 warning, 1 error in 10.42s =========</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- fava
- fava.dist

  :white_check_mark: 4 packages built:

- beanquery (python313Packages.beanquery)
- beanquery.dist (python313Packages.beanquery.dist)
- python312Packages.beanquery
- python312Packages.beanquery.dist

---

Error logs: `aarch64-darwin`

fava
<pre>        with watcher:
            watcher.update([watcher_paths.file1], [])

            watcher_paths.file1.unlink()
>           assert _watcher_poll_check(watcher)
E           assert False
E            +  where False = _watcher_poll_check(<fava.core.watcher.WatchfilesWatcher object at 0x107b9ce10>)

tests/test_core_watcher.py:133: AssertionError
=============================== warnings summary ===============================
tests/test_cli.py:69
  /nix/build/nix-build-fava-1.30.5.drv-4421-3932766532/fava-frontend-1.30.5/tests/test_cli.py:69: PytestUnknownMarkWarning: Unknown pytest.mark.no_cover - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.no_cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_core_watcher.py::test_watchfiles_watcher - assert False
FAILED tests/test_core_watcher.py::test_watchfiles_watcher_recognises_change_to_previously_deleted_file - assert False
ERROR tests/test_cli.py::test_cli - PermissionError: [Errno 1] Operation not permitted
========= 2 failed, 452 passed, 2 skipped, 1 warning, 1 error in 7.28s =========</pre>
