From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: 2.4.3 -> 2.5.1, fix makeWrapperArgs
Date: Fri, 16 Oct 2026 19:21:29 +0000
Message-ID: <570486.c6222991345@nixpkgs.nixlore.dev>
In-Reply-To: <570486@nixpkgs.nixlore.dev>
References: <570486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570486#issuecomment-6222991345
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570486`
Commit: `cfbccb6fcfdc656a4f8ba53dce4697974e2630b7`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- poetry
- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up

---

poetry
<pre>/build/source/tests/utils/test_helpers.py:381: Failed
=========================== short test summary info ============================
SKIPPED [1] tests/console/commands/test_run.py:158: Poetry only installs CMD script files for console scripts of editable dependencies on Windows
SKIPPED [3] tests/console/commands/env/test_activate.py:64: Only Windows shells
SKIPPED [1] tests/console/commands/self/test_sync.py:26: Only relevant for `poetry self install`
SKIPPED [1] tests/console/commands/test_sync.py:26: Only relevant for `poetry install`
SKIPPED [1] tests/installation/test_executor.py:513: https://github.com/python-poetry/poetry/issues/7983
SKIPPED [1] tests/utils/env/test_env_manager.py:1412: requires darwin
SKIPPED [6] tests/utils/env/test_env_site_packages.py:156: Windows path separators
SKIPPED [19] tests/utils/test_compat.py:43: Windows paths
SKIPPED [1] tests/utils/test_python_manager.py:104: Windows only
SKIPPED [1] tests/vcs/git/test_system.py:32: These tests requires git cli
SKIPPED [1] tests/vcs/git/test_system.py:48: These tests requires git cli
SKIPPED [1] tests/vcs/git/test_system.py:37: These tests requires git cli
SKIPPED [1] tests/vcs/git/test_system.py:43: These tests requires git cli
XFAIL tests/puzzle/test_solver.py::test_solver_local_version_variant_is_not_wrongly_excluded - The dependencies of a plain release leak onto its local variants, because `==2.12.1` also matches `2.12.1+cpu`. Only the resulting orphan decisions are handled, not the leak itself.
XFAIL tests/puzzle/test_solver.py::test_solver_local_version_variant_is_not_wrongly_excluded_via_stale_lock - The dependencies of a plain release leak onto its local variants, because `==2.12.1` also matches `2.12.1+cpu`. Only the resulting orphan decisions are handled, not the leak itself.
FAILED tests/console/test_application.py::test_no_slow_imports_when_importing_the_cli_entrypoint - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/xahxrjs30p3mw0a42bqg9i...
FAILED tests/utils/test_helpers.py::test_extractall_sdist_no_symlink_path_traversal_via_directory_symlink - Failed: DID NOT RAISE OutsideDestinationError
======= 2 failed, 3262 passed, 38 skipped, 2 xfailed in 98.71s (0:01:38) =======</pre>
