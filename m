From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-cstruct: 6.1 -> 6.2
Date: Sun, 11 Jan 2026 16:51:00 +0000
Message-ID: <478770.c3735020656@nixpkgs.nixlore.dev>
In-Reply-To: <478770@nixpkgs.nixlore.dev>
References: <478770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478770#issuecomment-3735020656
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#478770](https://github.com/NixOS/nixpkgs/pull/478770)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478770`
Commit: [`cab53706906a956302428c825c6b4e71af48b7fc`](https://github.com/NixOS/nixpkgs/commit/cab53706906a956302428c825c6b4e71af48b7fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cab53706906a956302428c825c6b4e71af48b7fc..pull/478770/head))
Merge: [`2df7769cf3e2294783273aa532e17637ee3352d6`](https://github.com/NixOS/nixpkgs/commit/2df7769cf3e2294783273aa532e17637ee3352d6)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/20898468379

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- unblob
- unblob.dist

  :white_check_mark: 8 packages built:

- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts
- jefferson
- jefferson.dist
- python313Packages.cstruct
- python313Packages.cstruct.dist
- python314Packages.cstruct
- python314Packages.cstruct.dist

---

Error logs: `aarch64-linux`

unblob
<pre>=============================== warnings summary ===============================
tests/test_handlers.py: 1560 warnings
  /nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1630) is multi-threaded, use of fork() may lead to deadlocks in the child.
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
=== 12 failed, 936 passed, 1 skipped, 1 deselected, 1560 warnings in 51.23s ====</pre>
