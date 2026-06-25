From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briefcase: init at 0.4.4
Date: Thu, 25 Jun 2026 07:28:36 +0000
Message-ID: <534663.r4568817729@nixpkgs.nixlore.dev>
In-Reply-To: <534663@nixpkgs.nixlore.dev>
References: <534663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534663#pullrequestreview-4568817729
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result for [#534663](https://github.com/NixOS/nixpkgs/pull/534663)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534663`
Commit: [`b58a8d93a603e6ab841833ca3a829fd4a64cde40`](https://github.com/NixOS/nixpkgs/commit/b58a8d93a603e6ab841833ca3a829fd4a64cde40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b58a8d93a603e6ab841833ca3a829fd4a64cde40..pull/534663/head))
Merge: [`0b8e864c49090cf342d1873148c414d0df14409b`](https://github.com/NixOS/nixpkgs/commit/0b8e864c49090cf342d1873148c414d0df14409b)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/28152644271

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- briefcase (python313Packages.briefcase)
- briefcase.dist (python313Packages.briefcase.dist)
- python314Packages.briefcase
- python314Packages.briefcase.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- briefcase (python313Packages.briefcase)
- briefcase.dist (python313Packages.briefcase.dist)
- python314Packages.briefcase
- python314Packages.briefcase.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- briefcase (python313Packages.briefcase)
- briefcase.dist (python313Packages.briefcase.dist)
- python314Packages.briefcase
- python314Packages.briefcase.dist

---

Error logs: `x86_64-darwin`

briefcase
<pre>
../../../source/tests/test_mainline.py:186: AssertionError
----------------------------- Captured stdout call -----------------------------

The Python interpreter that is being used to run Briefcase has been compiled for x86_64, and is running in emulation mode on Apple Silicon hardware. You must use a Python interpreter that has been compiled for Apple Silicon, or is a Universal binary.
Saving log... started

Log saved to /nix/build/nix-30136-916308396/pytest-of-_nixbld1/pytest-0/test_interrupted_command_with_0/logs/briefcase.2026_06_25-07_03_16.create.log

Saving log... done
=========================== short test summary info ============================
FAILED tests/platforms/macOS/app/package/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/app/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/test_mainline.py::test_command_warning - assert 200 == 0
FAILED tests/test_mainline.py::test_unknown_command_error - Failed: DID NOT RAISE &lt;class &#x27;ValueError&#x27;&gt;
FAILED tests/test_mainline.py::test_interrupted_command - assert 200 == -42
FAILED tests/test_mainline.py::test_interrupted_command_with_log - assert 200 == -42
===== 8 failed, 3701 passed, 47 skipped, 67 deselected in 62.79s (0:01:02) =====</pre>

python314Packages.briefcase
<pre>
../../../source/tests/test_mainline.py:186: AssertionError
----------------------------- Captured stdout call -----------------------------

The Python interpreter that is being used to run Briefcase has been compiled for x86_64, and is running in emulation mode on Apple Silicon hardware. You must use a Python interpreter that has been compiled for Apple Silicon, or is a Universal binary.
Saving log... started

Log saved to /nix/build/nix-30136-916308397/pytest-of-_nixbld2/pytest-0/test_interrupted_command_with_0/logs/briefcase.2026_06_25-07_03_17.create.log

Saving log... done
=========================== short test summary info ============================
FAILED tests/platforms/macOS/app/package/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/app/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/test_mainline.py::test_command_warning - assert 200 == 0
FAILED tests/test_mainline.py::test_unknown_command_error - Failed: DID NOT RAISE &lt;class &#x27;ValueError&#x27;&gt;
FAILED tests/test_mainline.py::test_interrupted_command - assert 200 == -42
FAILED tests/test_mainline.py::test_interrupted_command_with_log - assert 200 == -42
===== 8 failed, 3701 passed, 47 skipped, 67 deselected in 63.25s (0:01:03) =====</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- briefcase (python313Packages.briefcase)
- briefcase.dist (python313Packages.briefcase.dist)
- python314Packages.briefcase
- python314Packages.briefcase.dist

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
