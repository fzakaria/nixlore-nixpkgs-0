From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scalene: 1.5.52 -> 1.5.55
Date: Thu, 16 Oct 2025 08:10:53 +0000
Message-ID: <452340.c3409713724@nixpkgs.nixlore.dev>
In-Reply-To: <452340@nixpkgs.nixlore.dev>
References: <452340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452340#issuecomment-3409713724
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452340`
Commit: [`b8073a577ad72fc8e9cc52283cc5ac8cae0c95c7`](https://github.com/NixOS/nixpkgs/commit/b8073a577ad72fc8e9cc52283cc5ac8cae0c95c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8073a577ad72fc8e9cc52283cc5ac8cae0c95c7..pull/452340/head))
Merge: [`2a41843c5cf63d6034622eae360c98dafd09dc90`](https://github.com/NixOS/nixpkgs/commit/2a41843c5cf63d6034622eae360c98dafd09dc90)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18554596565

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.scalene
- python312Packages.scalene.dist
- scalene (python313Packages.scalene)
- scalene.dist (python313Packages.scalene.dist)

---

Error logs: `x86_64-linux`

python312Packages.scalene
<pre>                errno_num = int(hex_errno, 16)
                if err_msg == &quot;noexec:chdir&quot;:
                    err_msg = &quot;&quot;
                    # The error must be from chdir(cwd).
                    err_filename = cwd
                elif err_msg == &quot;noexec&quot;:
                    err_msg = &quot;&quot;
                    err_filename = None
                else:
                    err_filename = orig_executable
                if errno_num != 0:
                    err_msg = os.strerror(errno_num)
                if err_filename is not None:
&gt;                   raise child_exception_type(errno_num, err_msg, err_filename)
E                   FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/scalenevkw9ljsh/python&#x27;

/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/subprocess.py:1955: FileNotFoundError
=========================== short test summary info ============================
FAILED tests/test_nested_package_relative_import.py::test_nested_package_relative_import - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/scalenevkw9ljsh/python&#x27;
================= 1 failed, 154 passed, 1 deselected in 29.73s =================</pre>

scalene
<pre>                errno_num = int(hex_errno, 16)
                if err_msg == &quot;noexec:chdir&quot;:
                    err_msg = &quot;&quot;
                    # The error must be from chdir(cwd).
                    err_filename = cwd
                elif err_msg == &quot;noexec&quot;:
                    err_msg = &quot;&quot;
                    err_filename = None
                else:
                    err_filename = orig_executable
                if errno_num != 0:
                    err_msg = os.strerror(errno_num)
                if err_filename is not None:
&gt;                   raise child_exception_type(errno_num, err_msg, err_filename)
E                   FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/scalene5f62nqo1/python&#x27;

/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/subprocess.py:1972: FileNotFoundError
=========================== short test summary info ============================
FAILED tests/test_nested_package_relative_import.py::test_nested_package_relative_import - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/scalene5f62nqo1/python&#x27;
================= 1 failed, 154 passed, 1 deselected in 29.96s =================</pre>

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
