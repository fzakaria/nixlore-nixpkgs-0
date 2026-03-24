From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.duct-py: fix build
Date: Tue, 24 Mar 2026 19:37:14 +0000
Message-ID: <502906.c4120874988@nixpkgs.nixlore.dev>
In-Reply-To: <502906@nixpkgs.nixlore.dev>
References: <502906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502906#issuecomment-4120874988
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#502906](https://github.com/NixOS/nixpkgs/pull/502906)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502906`
Commit: [`0172dbc5c52b9edebb5f0cf362d76f54ed084273`](https://github.com/NixOS/nixpkgs/commit/0172dbc5c52b9edebb5f0cf362d76f54ed084273) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0172dbc5c52b9edebb5f0cf362d76f54ed084273..pull/502906/head))
Merge: [`7f8245c74d12329129913fca7ba39a5df077470b`](https://github.com/NixOS/nixpkgs/commit/7f8245c74d12329129913fca7ba39a5df077470b)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23508470505

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.duct-py
- python313Packages.duct-py.dist
- python314Packages.duct-py
- python314Packages.duct-py.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.duct-py
- python313Packages.duct-py.dist
- python314Packages.duct-py
- python314Packages.duct-py.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.duct-py
- python313Packages.duct-py.dist
- python314Packages.duct-py
- python314Packages.duct-py.dist

---

Error logs: `x86_64-darwin`

python313Packages.duct-py
<pre>test_duct.py:929: AssertionError
----------------------------- Captured stderr call -----------------------------
ps: time: requires entitlement
=============================== warnings summary ===============================
test_duct.py::test_poll
  /nix/build/nix-62235-3602820566/source/test_duct.py:571: DeprecationWarning: use poll instead
    deprecated_output = handle.try_wait()

test_duct.py: 10664 warnings
  /nix/build/nix-62235-3602820566/source/test_duct.py:883: DeprecationWarning: use poll instead
    assert reader.try_wait() is None

test_duct.py: 8020 warnings
  /nix/build/nix-62235-3602820566/source/test_duct.py:917: DeprecationWarning: use poll instead
    assert reader.try_wait() is None

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_duct.py::test_zombies_reaped - AssertionError: assert 1 == 0
========= 1 failed, 46 passed, 1 deselected, 18685 warnings in 27.15s ==========</pre>

python314Packages.duct-py
<pre>test_duct.py:929: AssertionError
----------------------------- Captured stderr call -----------------------------
ps: time: requires entitlement
=============================== warnings summary ===============================
test_duct.py::test_poll
  /nix/build/nix-62235-3602820567/source/test_duct.py:571: DeprecationWarning: use poll instead
    deprecated_output = handle.try_wait()

test_duct.py: 10778 warnings
  /nix/build/nix-62235-3602820567/source/test_duct.py:883: DeprecationWarning: use poll instead
    assert reader.try_wait() is None

test_duct.py: 2049 warnings
  /nix/build/nix-62235-3602820567/source/test_duct.py:917: DeprecationWarning: use poll instead
    assert reader.try_wait() is None

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_duct.py::test_zombies_reaped - AssertionError: assert 1 == 0
========= 1 failed, 46 passed, 1 deselected, 12828 warnings in 28.61s ==========</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.duct-py
- python313Packages.duct-py.dist
- python314Packages.duct-py
- python314Packages.duct-py.dist

---

Error logs: `aarch64-darwin`

python313Packages.duct-py
<pre>test_duct.py:929: AssertionError
----------------------------- Captured stderr call -----------------------------
ps: time: requires entitlement
=============================== warnings summary ===============================
test_duct.py::test_poll
  /nix/build/nix-4478-292251677/source/test_duct.py:571: DeprecationWarning: use poll instead
    deprecated_output = handle.try_wait()

test_duct.py: 14752 warnings
  /nix/build/nix-4478-292251677/source/test_duct.py:883: DeprecationWarning: use poll instead
    assert reader.try_wait() is None

test_duct.py: 20037 warnings
  /nix/build/nix-4478-292251677/source/test_duct.py:917: DeprecationWarning: use poll instead
    assert reader.try_wait() is None

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_duct.py::test_zombies_reaped - AssertionError: assert 1 == 0
========= 1 failed, 46 passed, 1 deselected, 34790 warnings in 15.11s ==========</pre>

python314Packages.duct-py
<pre>test_duct.py:929: AssertionError
----------------------------- Captured stderr call -----------------------------
ps: time: requires entitlement
=============================== warnings summary ===============================
test_duct.py::test_poll
  /nix/build/nix-4478-292251678/source/test_duct.py:571: DeprecationWarning: use poll instead
    deprecated_output = handle.try_wait()

test_duct.py: 19147 warnings
  /nix/build/nix-4478-292251678/source/test_duct.py:883: DeprecationWarning: use poll instead
    assert reader.try_wait() is None

test_duct.py: 16822 warnings
  /nix/build/nix-4478-292251678/source/test_duct.py:917: DeprecationWarning: use poll instead
    assert reader.try_wait() is None

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_duct.py::test_zombies_reaped - AssertionError: assert 1 == 0
========= 1 failed, 46 passed, 1 deselected, 35970 warnings in 15.09s ==========</pre>
