From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-fontconfig: 0.6.0 -> 0.6.1
Date: Thu, 17 Jul 2025 00:09:37 +0000
Message-ID: <425844.c3081877957@nixpkgs.nixlore.dev>
In-Reply-To: <425844@nixpkgs.nixlore.dev>
References: <425844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425844#issuecomment-3081877957
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425844 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16332838751

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.python-fontconfig
- python312Packages.python-fontconfig.dist
- python313Packages.python-fontconfig
- python313Packages.python-fontconfig.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.python-fontconfig
- python312Packages.python-fontconfig.dist
- python313Packages.python-fontconfig
- python313Packages.python-fontconfig.dist

---

Error logs: `aarch64-linux`

python312Packages.python-fontconfig
<pre>Test the opentype font weight
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/python_fontconfig-0.6.1/test/test.py", line 70, in test_opentype_weight
    self.assertEqual(fc.opentype_weight, 400.0)
AssertionError: 700.0 != 400.0

======================================================================
FAIL: test_weight (__main__.FcFontTestCase.test_weight)
Test the font weight
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/python_fontconfig-0.6.1/test/test.py", line 65, in test_weight
    self.assertEqual(fc.weight, 80)
AssertionError: 200 != 80

----------------------------------------------------------------------
Ran 8 tests in 0.002s

FAILED (failures=2, expected failures=1)</pre>

python313Packages.python-fontconfig
<pre>Traceback (most recent call last):
  File "/build/python_fontconfig-0.6.1/test/test.py", line 70, in test_opentype_weight
    self.assertEqual(fc.opentype_weight, 400.0)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 700.0 != 400.0

======================================================================
FAIL: test_weight (__main__.FcFontTestCase.test_weight)
Test the font weight
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/python_fontconfig-0.6.1/test/test.py", line 65, in test_weight
    self.assertEqual(fc.weight, 80)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
AssertionError: 200 != 80

----------------------------------------------------------------------
Ran 8 tests in 0.002s

FAILED (failures=2, expected failures=1)</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.python-fontconfig
- python312Packages.python-fontconfig.dist
- python313Packages.python-fontconfig
- python313Packages.python-fontconfig.dist

---

Error logs: `x86_64-darwin`

python312Packages.python-fontconfig
<pre>Test the opentype font weight
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/build/nix-build-python3.12-python-fontconfig-0.6.1.drv-0/python_fontconfig-0.6.1/test/test.py", line 70, in test_opentype_weight
    self.assertEqual(fc.opentype_weight, 400.0)
AssertionError: 700.0 != 400.0

======================================================================
FAIL: test_weight (__main__.FcFontTestCase.test_weight)
Test the font weight
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/build/nix-build-python3.12-python-fontconfig-0.6.1.drv-0/python_fontconfig-0.6.1/test/test.py", line 65, in test_weight
    self.assertEqual(fc.weight, 80)
AssertionError: 200 != 80

----------------------------------------------------------------------
Ran 8 tests in 0.004s

FAILED (failures=2, expected failures=1)</pre>

python313Packages.python-fontconfig
<pre>Traceback (most recent call last):
  File "/nix/build/nix-build-python3.13-python-fontconfig-0.6.1.drv-0/python_fontconfig-0.6.1/test/test.py", line 70, in test_opentype_weight
    self.assertEqual(fc.opentype_weight, 400.0)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 700.0 != 400.0

======================================================================
FAIL: test_weight (__main__.FcFontTestCase.test_weight)
Test the font weight
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/build/nix-build-python3.13-python-fontconfig-0.6.1.drv-0/python_fontconfig-0.6.1/test/test.py", line 65, in test_weight
    self.assertEqual(fc.weight, 80)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
AssertionError: 200 != 80

----------------------------------------------------------------------
Ran 8 tests in 0.005s

FAILED (failures=2, expected failures=1)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.python-fontconfig
- python312Packages.python-fontconfig.dist
- python313Packages.python-fontconfig
- python313Packages.python-fontconfig.dist

---

Error logs: `aarch64-darwin`

python312Packages.python-fontconfig
<pre>Test the opentype font weight
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/build/nix-build-python3.12-python-fontconfig-0.6.1.drv-0/python_fontconfig-0.6.1/test/test.py", line 70, in test_opentype_weight
    self.assertEqual(fc.opentype_weight, 400.0)
AssertionError: 700.0 != 400.0

======================================================================
FAIL: test_weight (__main__.FcFontTestCase.test_weight)
Test the font weight
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/build/nix-build-python3.12-python-fontconfig-0.6.1.drv-0/python_fontconfig-0.6.1/test/test.py", line 65, in test_weight
    self.assertEqual(fc.weight, 80)
AssertionError: 200 != 80

----------------------------------------------------------------------
Ran 8 tests in 0.001s

FAILED (failures=2, expected failures=1)</pre>

python313Packages.python-fontconfig
<pre>Traceback (most recent call last):
  File "/nix/build/nix-build-python3.13-python-fontconfig-0.6.1.drv-0/python_fontconfig-0.6.1/test/test.py", line 70, in test_opentype_weight
    self.assertEqual(fc.opentype_weight, 400.0)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 700.0 != 400.0

======================================================================
FAIL: test_weight (__main__.FcFontTestCase.test_weight)
Test the font weight
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/build/nix-build-python3.13-python-fontconfig-0.6.1.drv-0/python_fontconfig-0.6.1/test/test.py", line 65, in test_weight
    self.assertEqual(fc.weight, 80)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
AssertionError: 200 != 80

----------------------------------------------------------------------
Ran 8 tests in 0.002s

FAILED (failures=2, expected failures=1)</pre>
