From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Wed, 18 Feb 2026 19:06:11 +0000
Message-ID: <485482.r3821706878@nixpkgs.nixlore.dev>
In-Reply-To: <485482@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#pullrequestreview-3821706878
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#485482](https://github.com/NixOS/nixpkgs/pull/485482)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485482`
Commit: [`0acd51428f515d5c45e355f3197f751b72195313`](https://github.com/NixOS/nixpkgs/commit/0acd51428f515d5c45e355f3197f751b72195313) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0acd51428f515d5c45e355f3197f751b72195313..pull/485482/head))
Merge: [`2a6a467c4c100c19264005be8f72a2f5809be4c1`](https://github.com/NixOS/nixpkgs/commit/2a6a467c4c100c19264005be8f72a2f5809be4c1)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22153208339

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- inventree-part-import
- inventree-part-import.dist
- python313Packages.cutie
- python313Packages.cutie.dist
- python313Packages.error-helper
- python313Packages.error-helper.dist
- python313Packages.inventree
- python313Packages.inventree.dist
- python313Packages.isocodes
- python313Packages.isocodes.dist
- python313Packages.mouser
- python313Packages.mouser.dist
- python314Packages.cutie
- python314Packages.cutie.dist
- python314Packages.error-helper
- python314Packages.error-helper.dist
- python314Packages.inventree
- python314Packages.inventree.dist
- python314Packages.isocodes
- python314Packages.isocodes.dist
- python314Packages.mouser
- python314Packages.mouser.dist

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- inventree-part-import
- inventree-part-import.dist
- python313Packages.cutie
- python313Packages.cutie.dist
- python313Packages.error-helper
- python313Packages.error-helper.dist
- python313Packages.inventree
- python313Packages.inventree.dist
- python313Packages.isocodes
- python313Packages.isocodes.dist
- python313Packages.mouser
- python313Packages.mouser.dist
- python314Packages.cutie
- python314Packages.cutie.dist
- python314Packages.error-helper
- python314Packages.error-helper.dist
- python314Packages.inventree
- python314Packages.inventree.dist
- python314Packages.isocodes
- python314Packages.isocodes.dist
- python314Packages.mouser
- python314Packages.mouser.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- inventree-part-import
- inventree-part-import.dist
- python313Packages.isocodes
- python313Packages.isocodes.dist
- python314Packages.isocodes
- python314Packages.isocodes.dist

  :white_check_mark: 16 packages built:

- python313Packages.cutie
- python313Packages.cutie.dist
- python313Packages.error-helper
- python313Packages.error-helper.dist
- python313Packages.inventree
- python313Packages.inventree.dist
- python313Packages.mouser
- python313Packages.mouser.dist
- python314Packages.cutie
- python314Packages.cutie.dist
- python314Packages.error-helper
- python314Packages.error-helper.dist
- python314Packages.inventree
- python314Packages.inventree.dist
- python314Packages.mouser
- python314Packages.mouser.dist

---

Error logs: `x86_64-darwin`

python313Packages.isocodes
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
E                   FileNotFoundError: [Errno 2] No such file or directory: &#x27;arch&#x27;

/nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/lib/python3.13/subprocess.py:1991: FileNotFoundError
=========================== short test summary info ============================
FAILED isocodes/__pyinstaller/test_pyinstaller.py::test_pyi_isocodes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;arch&#x27;
======================== 1 failed, 135 passed in 21.40s ========================</pre>

python314Packages.isocodes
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
E                   FileNotFoundError: [Errno 2] No such file or directory: &#x27;arch&#x27;

/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/subprocess.py:1989: FileNotFoundError
=========================== short test summary info ============================
FAILED isocodes/__pyinstaller/test_pyinstaller.py::test_pyi_isocodes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;arch&#x27;
======================== 1 failed, 135 passed in 13.61s ========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- inventree-part-import
- inventree-part-import.dist
- python313Packages.isocodes
- python313Packages.isocodes.dist
- python314Packages.isocodes
- python314Packages.isocodes.dist

  :white_check_mark: 16 packages built:

- python313Packages.cutie
- python313Packages.cutie.dist
- python313Packages.error-helper
- python313Packages.error-helper.dist
- python313Packages.inventree
- python313Packages.inventree.dist
- python313Packages.mouser
- python313Packages.mouser.dist
- python314Packages.cutie
- python314Packages.cutie.dist
- python314Packages.error-helper
- python314Packages.error-helper.dist
- python314Packages.inventree
- python314Packages.inventree.dist
- python314Packages.mouser
- python314Packages.mouser.dist

---

Error logs: `aarch64-darwin`

python313Packages.isocodes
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
E                   FileNotFoundError: [Errno 2] No such file or directory: &#x27;arch&#x27;

/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/subprocess.py:1991: FileNotFoundError
=========================== short test summary info ============================
FAILED isocodes/__pyinstaller/test_pyinstaller.py::test_pyi_isocodes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;arch&#x27;
======================== 1 failed, 135 passed in 11.61s ========================</pre>

python314Packages.isocodes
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
E                   FileNotFoundError: [Errno 2] No such file or directory: &#x27;arch&#x27;

/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/subprocess.py:1989: FileNotFoundError
=========================== short test summary info ============================
FAILED isocodes/__pyinstaller/test_pyinstaller.py::test_pyi_isocodes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;arch&#x27;
======================== 1 failed, 135 passed in 11.33s ========================</pre>
