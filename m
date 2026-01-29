From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasquatch: 4.5.1-5 -> 4.5.1-6
Date: Thu, 29 Jan 2026 15:16:36 +0000
Message-ID: <484387.c3818340112@nixpkgs.nixlore.dev>
In-Reply-To: <484387@nixpkgs.nixlore.dev>
References: <484387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484387#issuecomment-3818340112
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484387`
Commit: [`272af01b8e8206f4c6e8000dad185bffc79f0112`](https://github.com/NixOS/nixpkgs/commit/272af01b8e8206f4c6e8000dad185bffc79f0112) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/272af01b8e8206f4c6e8000dad185bffc79f0112..pull/484387/head))
Merge: [`78adf69c21f08706429ed512e57799d8d3ef5ad0`](https://github.com/NixOS/nixpkgs/commit/78adf69c21f08706429ed512e57799d8d3ef5ad0)

Logs: https://github.com/vlaci/nixpkgs-review-gha/actions/runs/21482967994

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- binwalk
- diffoscope
- diffoscope.dist
- diffoscope.man
- ghidra-extensions.ghidraninja-ghidra-scripts
- sasquatch
- sasquatch-v4be
- unblob
- unblob.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- unblob
- unblob.dist

  :white_check_mark: 4 packages built:

- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts
- sasquatch
- sasquatch-v4be

---

Error logs: `aarch64-linux`

unblob
<pre>    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_ascii] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_ascii_crc] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_old_ascii] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.engeniustech.engenius] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.partclone] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.sevenzip] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.tar] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[executable.elf.elf32] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[executable.elf.elf64] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.android.erofs] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.iso9660] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.ntfs] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.ubi.ubi] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.ubi.ubifs] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.yaffs] - Failed:
=== 15 failed, 933 passed, 1 skipped, 1 deselected, 1560 warnings in 52.67s ====</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts
- sasquatch
- sasquatch-v4be
- unblob
- unblob.dist
