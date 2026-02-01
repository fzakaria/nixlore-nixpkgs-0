From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: improve pkg-config integration
Date: Sun, 01 Feb 2026 22:38:10 +0000
Message-ID: <484091.c3832185601@nixpkgs.nixlore.dev>
In-Reply-To: <484091@nixpkgs.nixlore.dev>
References: <484091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484091#issuecomment-3832185601
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484091`
Commit: [`e7f7860fe98d24e61368f9ef9e04fa5036093723`](https://github.com/NixOS/nixpkgs/commit/e7f7860fe98d24e61368f9ef9e04fa5036093723) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7f7860fe98d24e61368f9ef9e04fa5036093723..pull/484091/head))
Merge: [`61fa437e325f97558bb9b24e010b6ada111c2fe8`](https://github.com/NixOS/nixpkgs/commit/61fa437e325f97558bb9b24e010b6ada111c2fe8)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21570076611

---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- blint
- blint.dist
- ghost
- ghost.dist
- knot-resolver-manager_6
- knot-resolver-manager_6.dist
- lief
- lief.py (python313Packages.lief, python313Packages.lief.py)
- python313Packages.hatasm
- python313Packages.hatasm.dist
- python313Packages.pex-entysec
- python313Packages.pex-entysec.dist
- python314Packages.hatasm
- python314Packages.hatasm.dist
- python314Packages.lief (python314Packages.lief.py)
- python314Packages.pex-entysec
- python314Packages.pex-entysec.dist
- trueseeing
- trueseeing.dist
- unblob
- unblob.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- unblob
- unblob.dist

  :white_check_mark: 19 packages built:

- blint
- blint.dist
- ghost
- ghost.dist
- knot-resolver-manager_6
- knot-resolver-manager_6.dist
- lief
- lief.py (python313Packages.lief, python313Packages.lief.py)
- python313Packages.hatasm
- python313Packages.hatasm.dist
- python313Packages.pex-entysec
- python313Packages.pex-entysec.dist
- python314Packages.hatasm
- python314Packages.hatasm.dist
- python314Packages.lief (python314Packages.lief.py)
- python314Packages.pex-entysec
- python314Packages.pex-entysec.dist
- trueseeing
- trueseeing.dist

---

Error logs: `aarch64-linux`

unblob
<pre>=============================== warnings summary ===============================
tests/test_handlers.py: 1560 warnings
  /nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1834) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_ascii] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_ascii_crc] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_old_ascii] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.engeniustech.engenius] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.partclone] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.tar] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[executable.elf.elf32] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[executable.elf.elf64] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.android.erofs] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.iso9660] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.ntfs] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.yaffs] - Failed:
=== 12 failed, 936 passed, 1 skipped, 1 deselected, 1560 warnings in 43.84s ====</pre>

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 13 packages built:

- blint
- blint.dist
- lief
- lief.py (python313Packages.lief, python313Packages.lief.py)
- python313Packages.hatasm
- python313Packages.hatasm.dist
- python314Packages.hatasm
- python314Packages.hatasm.dist
- python314Packages.lief (python314Packages.lief.py)
- trueseeing
- trueseeing.dist
- unblob
- unblob.dist

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 13 packages built:

- blint
- blint.dist
- lief
- lief.py (python313Packages.lief, python313Packages.lief.py)
- python313Packages.hatasm
- python313Packages.hatasm.dist
- python314Packages.hatasm
- python314Packages.hatasm.dist
- python314Packages.lief (python314Packages.lief.py)
- trueseeing
- trueseeing.dist
- unblob
- unblob.dist
