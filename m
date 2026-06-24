From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briefcase: init at 0.4.4
Date: Wed, 24 Jun 2026 16:28:42 +0000
Message-ID: <534663.c4791481181@nixpkgs.nixlore.dev>
In-Reply-To: <534663@nixpkgs.nixlore.dev>
References: <534663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534663#issuecomment-4791481181
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#534663](https://github.com/NixOS/nixpkgs/pull/534663)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534663`
Commit: [`7d85b7f380f8a654e98df61ee803567364d68d0e`](https://github.com/NixOS/nixpkgs/commit/7d85b7f380f8a654e98df61ee803567364d68d0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d85b7f380f8a654e98df61ee803567364d68d0e..pull/534663/head))
Merge: [`8cdb271e5c76ea5f43c2a6faabd9af085d7407a1`](https://github.com/NixOS/nixpkgs/commit/8cdb271e5c76ea5f43c2a6faabd9af085d7407a1)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/28112948226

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
### `x86_64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- briefcase (python313Packages.briefcase)
- briefcase.dist (python313Packages.briefcase.dist)
- python314Packages.briefcase
- python314Packages.briefcase.dist

---

Error logs: `x86_64-darwin`

briefcase
<pre>../../../source/tests/test_mainline.py:186: AssertionError
----------------------------- Captured stdout call -----------------------------

The Python interpreter that is being used to run Briefcase has been compiled for x86_64, and is running in emulation mode on Apple Silicon hardware. You must use a Python interpreter that has been compiled for Apple Silicon, or is a Universal binary.
Saving log... started

Log saved to /nix/build/nix-6642-480887397/pytest-of-_nixbld1/pytest-0/test_interrupted_command_with_0/logs/briefcase.2026_06_24-16_26_39.create.log

Saving log... done
=========================== short test summary info ============================
FAILED tests/platforms/linux/system/test_run.py::test_supported_host_os_docker - briefcase.exceptions.BriefcaseCommandError:
FAILED tests/platforms/macOS/app/package/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/app/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/test_mainline.py::test_command_warning - assert 200 == 0
FAILED tests/test_mainline.py::test_unknown_command_error - Failed: DID NOT RAISE &lt;class &#x27;ValueError&#x27;&gt;
FAILED tests/test_mainline.py::test_interrupted_command - assert 200 == -42
FAILED tests/test_mainline.py::test_interrupted_command_with_log - assert 200 == -42
===== 9 failed, 3738 passed, 47 skipped, 29 deselected in 95.13s (0:01:35) =====</pre>

python314Packages.briefcase
<pre>../../../source/tests/test_mainline.py:186: AssertionError
----------------------------- Captured stdout call -----------------------------

The Python interpreter that is being used to run Briefcase has been compiled for x86_64, and is running in emulation mode on Apple Silicon hardware. You must use a Python interpreter that has been compiled for Apple Silicon, or is a Universal binary.
Saving log... started

Log saved to /nix/build/nix-6642-480887398/pytest-of-_nixbld2/pytest-0/test_interrupted_command_with_0/logs/briefcase.2026_06_24-16_26_40.create.log

Saving log... done
=========================== short test summary info ============================
FAILED tests/platforms/linux/system/test_run.py::test_supported_host_os_docker - briefcase.exceptions.BriefcaseCommandError:
FAILED tests/platforms/macOS/app/package/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/app/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_open.py::test_open - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/platforms/macOS/xcode/test_package.py::test_verify - briefcase.exceptions.BriefcaseCommandError: The Python interpreter that is ...
FAILED tests/test_mainline.py::test_command_warning - assert 200 == 0
FAILED tests/test_mainline.py::test_unknown_command_error - Failed: DID NOT RAISE &lt;class &#x27;ValueError&#x27;&gt;
FAILED tests/test_mainline.py::test_interrupted_command - assert 200 == -42
FAILED tests/test_mainline.py::test_interrupted_command_with_log - assert 200 == -42
===== 9 failed, 3738 passed, 47 skipped, 29 deselected in 96.23s (0:01:36) =====</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- briefcase (python313Packages.briefcase)
- briefcase.dist (python313Packages.briefcase.dist)
- python314Packages.briefcase
- python314Packages.briefcase.dist

---

Error logs: `aarch64-darwin`

briefcase
<pre>Docker| ------------------------------------------------------------------
Docker| ------------------------------------------------------------------
Leaving Docker context.

Building Docker image... done

*************************************************************************
** WARNING: Python version mismatch!                                   **
*************************************************************************

    The system python3 provided by best/distro is 3.99.
    This is not the same as your local system (3.13).

    Ensure you have tested for Python version compatibility before
    releasing this app.

*************************************************************************
=========================== short test summary info ============================
FAILED tests/platforms/linux/system/test_run.py::test_supported_host_os_docker - briefcase.exceptions.BriefcaseCommandError:
========== 1 failed, 3746 passed, 47 skipped, 29 deselected in 39.56s ==========</pre>

python314Packages.briefcase
<pre>Docker| ------------------------------------------------------------------
Docker| ------------------------------------------------------------------
Leaving Docker context.

Building Docker image... done

*************************************************************************
** WARNING: Python version mismatch!                                   **
*************************************************************************

    The system python3 provided by best/distro is 3.99.
    This is not the same as your local system (3.14).

    Ensure you have tested for Python version compatibility before
    releasing this app.

*************************************************************************
=========================== short test summary info ============================
FAILED tests/platforms/linux/system/test_run.py::test_supported_host_os_docker - briefcase.exceptions.BriefcaseCommandError:
========== 1 failed, 3746 passed, 47 skipped, 29 deselected in 39.30s ==========</pre>
