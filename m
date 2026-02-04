From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sprite: init at 0.0.1-rc41
Date: Wed, 04 Feb 2026 19:41:13 +0000
Message-ID: <486489.c3849392161@nixpkgs.nixlore.dev>
In-Reply-To: <486489@nixpkgs.nixlore.dev>
References: <486489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486489#issuecomment-3849392161
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486489`
Commit: [`4366b6beff46294c317a4e8737b050c99d1d3d64`](https://github.com/NixOS/nixpkgs/commit/4366b6beff46294c317a4e8737b050c99d1d3d64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4366b6beff46294c317a4e8737b050c99d1d3d64..pull/486489/head))
Merge: [`e0ed46eeff0e1b544daaf25e00e6576c37f4bcdd`](https://github.com/NixOS/nixpkgs/commit/e0ed46eeff0e1b544daaf25e00e6576c37f4bcdd)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/21685356864

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sprite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sprite

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sprite

---

Error logs: `x86_64-darwin`

sprite
<pre>  File &quot;/nix/store/2ijfsmm1cggy6lb5x135ml8gn2z1h33q-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 526, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xskn78gds5x121x4spkjgma73bxp5zzf-python3-3.13.11-env/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/2ijfsmm1cggy6lb5x135ml8gn2z1h33q-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/xskn78gds5x121x4spkjgma73bxp5zzf-python3-3.13.11-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/xskn78gds5x121x4spkjgma73bxp5zzf-python3-3.13.11-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xskn78gds5x121x4spkjgma73bxp5zzf-python3-3.13.11-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xskn78gds5x121x4spkjgma73bxp5zzf-python3-3.13.11-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sprite

---

Error logs: `aarch64-darwin`

sprite
<pre>  File &quot;/nix/store/alb1dd9d6d26z1mmpydgggm7k3nz7j8d-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 526, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mgrv4nkq5il492ky7j182w8bsg1lpk6a-python3-3.13.11-env/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/alb1dd9d6d26z1mmpydgggm7k3nz7j8d-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/mgrv4nkq5il492ky7j182w8bsg1lpk6a-python3-3.13.11-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/mgrv4nkq5il492ky7j182w8bsg1lpk6a-python3-3.13.11-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mgrv4nkq5il492ky7j182w8bsg1lpk6a-python3-3.13.11-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mgrv4nkq5il492ky7j182w8bsg1lpk6a-python3-3.13.11-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>
