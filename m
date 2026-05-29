From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Fri, 29 May 2026 17:58:48 +0000
Message-ID: <519077.c4578232592@nixpkgs.nixlore.dev>
In-Reply-To: <519077@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#issuecomment-4578232592
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519077`
Commit: `2466995be3297df1fe94bd93f32c1a18a31bf8f3`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ut2004

---

ut2004
<pre>  ut2004-3374-preview> Running phase: installPhase
ut2004-3374-preview> Copying '/nix/store/ipmha3mamfc9vr0ns6vycn1r7ac7zlaw-ut2004.desktop/share/applications/ut2004.desktop' into '/nix/store/zs1mnz4zv2lr0hrln6z4igb6028zda1h-ut2004-3374-preview-17/share/applications'
ut2004-3374-preview> Copying '/nix/store/ipmha3mamfc9vr0ns6vycn1r7ac7zlaw-ut2004.desktop/share/applications/ut2004.desktop' into '/nix/store/zs1mnz4zv2lr0hrln6z4igb6028zda1h-ut2004-3374-preview-17/share/applications'
ut2004-3374-preview> Copying '/nix/store/ipmha3mamfc9vr0ns6vycn1r7ac7zlaw-ut2004.desktop/share/applications/ut2004.desktop' into '/nix/store/zs1mnz4zv2lr0hrln6z4igb6028zda1h-ut2004-3374-preview-17/share/applications'
ut2004-3374-preview> Running phase: fixupPhase
ut2004-3374-preview> checking for references to /nix/var/nix/b/5ikmsl049z3f2jmi32x674zcdi/ in /nix/store/zs1mnz4zv2lr0hrln6z4igb6028zda1h-ut2004-3374-preview-17...
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> _: line 2: patchelf: command not found
ut2004-3374-preview> patching script interpreter paths in /nix/store/zs1mnz4zv2lr0hrln6z4igb6028zda1h-ut2004-3374-preview-17
ut2004-3374-preview> stripping (with command strip and flags -S) in  /nix/store/zs1mnz4zv2lr0hrln6z4igb6028zda1h-ut2004-3374-preview-17/bin
ut2004-3374-preview> Traceback (most recent call last):
ut2004-3374-preview>   File "/nix/store/qkdxij32l7qz7zna7kf1xgwa5c851h1w-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 603, in <module>
ut2004-3374-preview>     with open_elf(interpreter_path) as interpreter:
ut2004-3374-preview>          ~~~~~~~~^^^^^^^^^^^^^^^^^^
ut2004-3374-preview>   File "/nix/store/3m2hi1bd0fkl3g7pik1z4vlmb0p1wb41-python3-3.13.13-env/lib/python3.13/contextlib.py", line 141, in __enter__
ut2004-3374-preview>     return next(self.gen)
ut2004-3374-preview>   File "/nix/store/qkdxij32l7qz7zna7kf1xgwa5c851h1w-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 30, in open_elf
ut2004-3374-preview>     yield ELFFile(stream)
ut2004-3374-preview>           ~~~~~~~^^^^^^^^
ut2004-3374-preview>   File "/nix/store/3m2hi1bd0fkl3g7pik1z4vlmb0p1wb41-python3-3.13.13-env/lib/python3.13/site-packages/elftools/elf/elffile.py", line 73, in __init__
ut2004-3374-preview>     self._identify_file()
ut2004-3374-preview>     ~~~~~~~~~~~~~~~~~~~^^
ut2004-3374-preview>   File "/nix/store/3m2hi1bd0fkl3g7pik1z4vlmb0p1wb41-python3-3.13.13-env/lib/python3.13/site-packages/elftools/elf/elffile.py", line 631, in _identify_file
ut2004-3374-preview>     elf_assert(magic == b'\x7fELF', 'Magic number does not match')
ut2004-3374-preview>     ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ut2004-3374-preview>   File "/nix/store/3m2hi1bd0fkl3g7pik1z4vlmb0p1wb41-python3-3.13.13-env/lib/python3.13/site-packages/elftools/common/utils.py", line 80, in elf_assert
ut2004-3374-preview>     _assert_with_exception(cond, msg, ELFError)
ut2004-3374-preview>     ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
ut2004-3374-preview>   File "/nix/store/3m2hi1bd0fkl3g7pik1z4vlmb0p1wb41-python3-3.13.13-env/lib/python3.13/site-packages/elftools/common/utils.py", line 143, in _assert_with_exception
ut2004-3374-preview>     raise exception_type(msg)
ut2004-3374-preview> elftools.common.exceptions.ELFError: Magic number does not match</pre>
