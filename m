From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.virtualenv-clone: migrate to pyproject
Date: Mon, 25 May 2026 20:47:07 +0000
Message-ID: <524182.c4537135309@nixpkgs.nixlore.dev>
In-Reply-To: <524182@nixpkgs.nixlore.dev>
References: <524182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524182#issuecomment-4537135309
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524182`
Commit: [`f0ed80602b11a0f0808c3d6f26e5ca4895bf5ea9`](https://github.com/NixOS/nixpkgs/commit/f0ed80602b11a0f0808c3d6f26e5ca4895bf5ea9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0ed80602b11a0f0808c3d6f26e5ca4895bf5ea9..pull/524182/head))
Merge: [`400dbe6c5ed6ad4a910c05ffc020d5caa0074a9b`](https://github.com/NixOS/nixpkgs/commit/400dbe6c5ed6ad4a910c05ffc020d5caa0074a9b)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/26418733880

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- pew
- pipenv
- virtualenv-clone (python313Packages.virtualenv-clone)
- python313Packages.virtualenvwrapper
- python314Packages.virtualenv-clone
- python314Packages.virtualenvwrapper

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- pew
- pipenv
- virtualenv-clone (python313Packages.virtualenv-clone)
- python313Packages.virtualenvwrapper
- python314Packages.virtualenv-clone
- python314Packages.virtualenvwrapper

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pipenv

  :white_check_mark: 5 packages built:

- pew
- virtualenv-clone (python313Packages.virtualenv-clone)
- python313Packages.virtualenvwrapper
- python314Packages.virtualenv-clone
- python314Packages.virtualenvwrapper

---

pipenv
<pre>E       PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/var&#x27;

/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/pathlib/_local.py:515: PermissionError
=============================== warnings summary ===============================
../../../store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: plugins

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [6] tests/unit/test_utils.py:444: Windows file paths tested
SKIPPED [1] tests/unit/test_utils.py:651: Windows test only
SKIPPED [1] tests/unit/test_utils_windows_executable.py:15: Windows test only
SKIPPED [1] tests/unit/test_utils_windows_executable.py:30: Windows test only
FAILED tests/unit/test_pylock.py::test_load_lockfile_without_pipfile - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/var&#x27;
============= 1 failed, 409 passed, 9 skipped, 4 warnings in 4.06s =============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pipenv

  :white_check_mark: 5 packages built:

- pew
- virtualenv-clone (python313Packages.virtualenv-clone)
- python313Packages.virtualenvwrapper
- python314Packages.virtualenv-clone
- python314Packages.virtualenvwrapper

---

pipenv
<pre>E       PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/var&#x27;

/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/pathlib/_local.py:515: PermissionError
=============================== warnings summary ===============================
../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: plugins

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [6] tests/unit/test_utils.py:444: Windows file paths tested
SKIPPED [1] tests/unit/test_utils.py:651: Windows test only
SKIPPED [1] tests/unit/test_utils_windows_executable.py:15: Windows test only
SKIPPED [1] tests/unit/test_utils_windows_executable.py:30: Windows test only
FAILED tests/unit/test_pylock.py::test_load_lockfile_without_pipfile - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/var&#x27;
============= 1 failed, 409 passed, 9 skipped, 4 warnings in 1.50s =============</pre>
