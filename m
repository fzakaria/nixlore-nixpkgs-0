From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hatchling: 1.31.0 -> 1.32.0
Date: Sat, 22 Aug 2026 11:03:46 +0000
Message-ID: <554653.c5379886836@nixpkgs.nixlore.dev>
In-Reply-To: <554653@nixpkgs.nixlore.dev>
References: <554653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554653#issuecomment-5379886836
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554653 --checkout commit --package python311Packages.poetry-core.passthru.tests --package python312Packages.poetry-core --package pypy311.passthru.tests --package python311Packages.poetry-core --package python313Packages.tomlkit.passthru.tests --package pypy311Packages.tomlkit --package pypy310Packages.poetry-core.passthru.tests --package python313Packages.hatchling --package python314Packages.poetry-core.passthru.tests --package python313Packages.poetry-core --package python315.passthru.tests --package python3Packages.hatchling --package pypy311Packages.poetry-core --package python315Packages.poetry-core.passthru.tests --package python314Packages.hatchling --package python3.passthru.tests --package python311Packages.tomlkit.passthru.tests --package python3Packages.tomlkit.passthru.tests --package pypy310Packages.tomlkit --package pypy310Packages.poetry-core --package python314Packages.tomlkit.passthru.tests --package python314.passthru.tests --package python315Packages.tomlkit --package pypy3Packages.hatchling --package python312.passthru.tests --package python315Packages.poetry-core --package python3Packages.poetry-core --package python315Packages.hatchling --package python314Packages.poetry-core --package python313Packages.poetry-core.passthru.tests --package python312Packages.hatchling --package pypy311Packages.poetry-core.passthru.tests --package python312Packages.poetry-core.passthru.tests --package python311Packages.hatchling --package python313.passthru.tests --package python314Packages.tomlkit --package pypy3Packages.tomlkit.passthru.tests --package python312Packages.tomlkit.passthru.tests --package python313Packages.tomlkit --package pypy3Packages.tomlkit --package python3Packages.tomlkit --package python315Packages.tomlkit.passthru.tests --package pypy310Packages.tomlkit.passthru.tests --package python312Packages.tomlkit --package pypy310Packages.hatchling --package pypy311Packages.tomlkit.passthru.tests --package python311Packages.tomlkit --package pypy311Packages.hatchling --package pypy3.passthru.tests --package python311.passthru.tests --package pypy310.passthru.tests --package pypy3Packages.poetry-core --package pypy3Packages.poetry-core.passthru.tests --package python3Packages.poetry-core.passthru.tests`
Commit: `b9cba33d74a9ac677a51543f9f81deed8a31628c`

---
### `aarch64-linux`

  :x: 21 packages failed to build:

- pypy3.passthru.tests.editable-script
- pypy3.passthru.tests.test-packageOverrides
- pypy310.passthru.tests.editable-script
- pypy310.passthru.tests.test-packageOverrides
- pypy310.passthru.tests.test-pythonPackagesExtensions
- pypy310Packages.hatchling
- pypy310Packages.poetry-core
- pypy310Packages.poetry-core.passthru.tests.withChecks
- pypy310Packages.tomlkit
- pypy310Packages.tomlkit.passthru.tests.withChecks
- pypy3Packages.poetry-core.passthru.tests.withChecks
- python3.passthru.tests.nixenv
- python3.passthru.tests.plain-venv
- python311.passthru.tests.test-packageOverrides
- python315.passthru.tests.condaExamplePackage
- python315.passthru.tests.nixenv
- python315.passthru.tests.nixenv-virtualenv
- python315.passthru.tests.plain-venv
- python315.passthru.tests.test-packageOverrides
- python315.passthru.tests.tkinter
- python315Packages.poetry-core.passthru.tests.withChecks

  :white_check_mark: 85 packages built:

- pypy3.passthru.tests.nixenv
- pypy3.passthru.tests.nixenv-venv
- pypy3.passthru.tests.plain
- pypy3.passthru.tests.test-pythonPackagesExtensions
- pypy310.passthru.tests.nixenv
- pypy310.passthru.tests.nixenv-venv
- pypy310.passthru.tests.plain
- pypy3Packages.hatchling
- pypy3Packages.poetry-core
- pypy3Packages.tomlkit
- pypy3Packages.tomlkit.passthru.tests.withChecks
- python3.passthru.tests.condaExamplePackage
- python3.passthru.tests.editable-script
- python3.passthru.tests.nixenv-venv
- python3.passthru.tests.nixenv-virtualenv
- python3.passthru.tests.pkg-config
- python3.passthru.tests.plain
- python3.passthru.tests.test-packageOverrides
- python3.passthru.tests.test-pythonPackagesExtensions
- python3.passthru.tests.tkinter
- python311.passthru.tests.condaExamplePackage
- python311.passthru.tests.cpython-gdb
- python311.passthru.tests.editable-script
- python311.passthru.tests.nix-pythonprefix-mypy
- python311.passthru.tests.nixenv
- python311.passthru.tests.nixenv-venv
- python311.passthru.tests.nixenv-virtualenv
- python311.passthru.tests.pkg-config
- python311.passthru.tests.plain
- python311.passthru.tests.plain-venv
- python311.passthru.tests.test-pythonPackagesExtensions
- python311.passthru.tests.tkinter
- python311Packages.hatchling
- python311Packages.poetry-core
- python311Packages.poetry-core.passthru.tests.withChecks
- python311Packages.tomlkit
- python311Packages.tomlkit.passthru.tests.withChecks
- python312.passthru.tests.condaExamplePackage
- python312.passthru.tests.cpython-gdb
- python312.passthru.tests.editable-script
- python312.passthru.tests.nix-pythonprefix-mypy
- python312.passthru.tests.nixenv
- python312.passthru.tests.nixenv-venv
- python312.passthru.tests.nixenv-virtualenv
- python312.passthru.tests.pkg-config
- python312.passthru.tests.plain
- python312.passthru.tests.plain-venv
- python312.passthru.tests.test-packageOverrides
- python312.passthru.tests.test-pythonPackagesExtensions
- python312.passthru.tests.tkinter
- python312Packages.hatchling
- python312Packages.poetry-core
- python312Packages.poetry-core.passthru.tests.withChecks
- python312Packages.tomlkit
- python312Packages.tomlkit.passthru.tests.withChecks
- python313.passthru.tests.condaExamplePackage
- python313.passthru.tests.editable-script
- python313.passthru.tests.nixenv
- python313.passthru.tests.nixenv-venv
- python313.passthru.tests.nixenv-virtualenv
- python313.passthru.tests.pkg-config
- python313.passthru.tests.plain
- python313.passthru.tests.plain-venv
- python313.passthru.tests.test-packageOverrides
- python313.passthru.tests.test-pythonPackagesExtensions
- python313.passthru.tests.tkinter
- python313Packages.hatchling
- python313Packages.poetry-core
- python313Packages.poetry-core.passthru.tests.withChecks
- python313Packages.tomlkit
- python313Packages.tomlkit.passthru.tests.withChecks
- python315.passthru.tests.editable-script
- python315.passthru.tests.nixenv-venv
- python315.passthru.tests.pkg-config
- python315.passthru.tests.plain
- python315.passthru.tests.test-pythonPackagesExtensions
- python315Packages.hatchling
- python315Packages.poetry-core
- python315Packages.tomlkit
- python315Packages.tomlkit.passthru.tests.withChecks
- python3Packages.hatchling
- python3Packages.poetry-core
- python3Packages.poetry-core.passthru.tests.withChecks
- python3Packages.tomlkit
- python3Packages.tomlkit.passthru.tests.withChecks

---

Error logs: `aarch64-linux`

python3.passthru.tests.nixenv
<pre>test_base_prefix (test_python.TestCasePython.test_base_prefix) ... FAIL
test_interpreter (test_python.TestCasePython.test_interpreter) ... ok
test_prefix (test_python.TestCasePython.test_prefix) ... ok
test_python_version (test_python.TestCasePython.test_python_version) ... ok
test_real_prefix (test_python.TestCasePython.test_real_prefix) ... skipped &#x27;sys.real_prefix is only set by virtualenv in case of Python 2.&#x27;
test_site_prefix (test_python.TestCasePython.test_site_prefix) ... ok

======================================================================
FAIL: test_base_prefix (test_python.TestCasePython.test_base_prefix)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/tests/test_python.py&quot;, line 47, in test_base_prefix
    self.assertNotEqual(sys.base_prefix, sysconfig.get_config_var(&#x27;prefix&#x27;))
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: &#x27;/nix/store/i5ycdpfd007n4xf24vy2rrjyffhb01zm-python3-3.14.7-env&#x27; == &#x27;/nix/store/i5ycdpfd007n4xf24vy2rrjyffhb01zm-python3-3.14.7-env&#x27;

----------------------------------------------------------------------
Ran 6 tests in 0.002s

FAILED (failures=1, skipped=1)</pre>

python3.passthru.tests.plain-venv
<pre>test_python_version (test_python.TestCasePython.test_python_version) ... ok
test_real_prefix (test_python.TestCasePython.test_real_prefix) ... skipped &#x27;sys.real_prefix is only set by virtualenv in case of Python 2.&#x27;
test_site_prefix (test_python.TestCasePython.test_site_prefix) ... ok

======================================================================
FAIL: test_base_prefix (test_python.TestCasePython.test_base_prefix)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/tests/test_python.py&quot;, line 49, in test_base_prefix
    self.assertEqual(sys.base_prefix, sysconfig.get_config_var(&#x27;prefix&#x27;))
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: &#x27;/nix/store/3inr3nxzqarhb9rh1z7s2s20j8c0395h-python3-3.14.7&#x27; != &#x27;/nix/store/vz372zinbdkbvf4r1c9ay0wy8bvbj3wx-python3-3.14.7-venv&#x27;
- /nix/store/3inr3nxzqarhb9rh1z7s2s20j8c0395h-python3-3.14.7
+ /nix/store/vz372zinbdkbvf4r1c9ay0wy8bvbj3wx-python3-3.14.7-venv

----------------------------------------------------------------------
Ran 6 tests in 0.002s

FAILED (failures=1, skipped=1)</pre>

python315.passthru.tests.nixenv
<pre>test_base_prefix (test_python.TestCasePython.test_base_prefix) ... FAIL
test_interpreter (test_python.TestCasePython.test_interpreter) ... ok
test_prefix (test_python.TestCasePython.test_prefix) ... ok
test_python_version (test_python.TestCasePython.test_python_version) ... ok
test_real_prefix (test_python.TestCasePython.test_real_prefix) ... skipped &#x27;sys.real_prefix is only set by virtualenv in case of Python 2.&#x27;
test_site_prefix (test_python.TestCasePython.test_site_prefix) ... ok

======================================================================
FAIL: test_base_prefix (test_python.TestCasePython.test_base_prefix)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/tests/test_python.py&quot;, line 47, in test_base_prefix
    self.assertNotEqual(sys.base_prefix, sysconfig.get_config_var(&#x27;prefix&#x27;))
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: &#x27;/nix/store/q0n2bzi0y2k3fk4ff8ydx1kdmvxcxy9q-python3-3.15.0rc1-env&#x27; == &#x27;/nix/store/q0n2bzi0y2k3fk4ff8ydx1kdmvxcxy9q-python3-3.15.0rc1-env&#x27;

----------------------------------------------------------------------
Ran 6 tests in 0.002s

FAILED (failures=1, skipped=1)</pre>

python315.passthru.tests.plain-venv
<pre>test_python_version (test_python.TestCasePython.test_python_version) ... ok
test_real_prefix (test_python.TestCasePython.test_real_prefix) ... skipped &#x27;sys.real_prefix is only set by virtualenv in case of Python 2.&#x27;
test_site_prefix (test_python.TestCasePython.test_site_prefix) ... ok

======================================================================
FAIL: test_base_prefix (test_python.TestCasePython.test_base_prefix)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/tests/test_python.py&quot;, line 49, in test_base_prefix
    self.assertEqual(sys.base_prefix, sysconfig.get_config_var(&#x27;prefix&#x27;))
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: &#x27;/nix/store/y911chj6xjj14s7vjn0lh3sayichbg6c-python3-3.15.0rc1&#x27; != &#x27;/nix/store/vay4w85np9iyszcx4a0cq8fwvfl1vmim-python3-3.15.0rc1-venv&#x27;
- /nix/store/y911chj6xjj14s7vjn0lh3sayichbg6c-python3-3.15.0rc1
+ /nix/store/vay4w85np9iyszcx4a0cq8fwvfl1vmim-python3-3.15.0rc1-venv

----------------------------------------------------------------------
Ran 6 tests in 0.004s

FAILED (failures=1, skipped=1)</pre>
