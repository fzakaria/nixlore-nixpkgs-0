From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ffmpy: 0.6.0 -> 0.6.1
Date: Thu, 21 Aug 2025 21:57:26 +0000
Message-ID: <435669.c3212194824@nixpkgs.nixlore.dev>
In-Reply-To: <435669@nixpkgs.nixlore.dev>
References: <435669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435669#issuecomment-3212194824
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435669 --package python313Packages.ffmpy --package python312Packages.ffmpy`
Commit: `37a5e92faebe15db08c6b9e6b340aa43aaa793b4`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.ffmpy
- python313Packages.ffmpy.dist (python313Packages.ffmpy.dist.dist)

  :white_check_mark: 2 packages built:

- python312Packages.ffmpy
- python312Packages.ffmpy.dist (python312Packages.ffmpy.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.ffmpy
- python312Packages.ffmpy.dist (python312Packages.ffmpy.dist.dist)
- python313Packages.ffmpy
- python313Packages.ffmpy.dist (python313Packages.ffmpy.dist.dist)

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.ffmpy
- python312Packages.ffmpy.dist (python312Packages.ffmpy.dist.dist)
- python313Packages.ffmpy
- python313Packages.ffmpy.dist (python313Packages.ffmpy.dist.dist)

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.ffmpy
- python312Packages.ffmpy.dist (python312Packages.ffmpy.dist.dist)
- python313Packages.ffmpy
- python313Packages.ffmpy.dist (python313Packages.ffmpy.dist.dist)

---

Error logs: `x86_64-linux`

python313Packages.ffmpy
<pre>    File "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/threading.py", line 994, in run
      self._target(*self._args, **self._kwargs)
      ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/ffmpy/ffmpy.py", line 123, in run
      raise FFRuntimeError(self.cmd, self.process.returncode, o_stdout, o_stderr)
  ffmpy.ffmpy.FFRuntimeError: `ffmpeg --long-run` exited with status -15

  STDOUT:

  STDERR:

    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_cmd_execution.py::test_invalid_executable_path - ffmpy.ffmpy.FFRuntimeError: `/tmp/foo/bar/ffmpeg` exited with status 127
FAILED tests/test_cmd_execution.py::test_other_oserror - ffmpy.ffmpy.FFRuntimeError: `/build/source/tests/ffmpeg/ffmpeg.go` exited w...
=================== 2 failed, 31 passed, 1 warning in 0.40s ====================</pre>
