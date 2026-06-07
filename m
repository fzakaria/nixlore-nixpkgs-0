From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tilelang: init at 0.1.10
Date: Sun, 07 Jun 2026 13:22:49 +0000
Message-ID: <528303.c4642799164@nixpkgs.nixlore.dev>
In-Reply-To: <528303@nixpkgs.nixlore.dev>
References: <528303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528303#issuecomment-4642799164
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528303`
Commit: `a80b12c98315e0b9a421ded66dc0de8c7311bdfa`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.tilelang
- python314Packages.tilelang

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.tilelang
- python314Packages.tilelang

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python313Packages.tilelang
- python314Packages.tilelang

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.tilelang
- python314Packages.tilelang

---

python313Packages.tilelang
<pre>  File &quot;/nix/store/ap1l8khm5y46spbxhz2z27n0cg8v7bqp-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 603, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9ypzk10rckqjgmb1a706n6a78a8vg580-python3-3.13.13-env/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/ap1l8khm5y46spbxhz2z27n0cg8v7bqp-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/9ypzk10rckqjgmb1a706n6a78a8vg580-python3-3.13.13-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/9ypzk10rckqjgmb1a706n6a78a8vg580-python3-3.13.13-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9ypzk10rckqjgmb1a706n6a78a8vg580-python3-3.13.13-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9ypzk10rckqjgmb1a706n6a78a8vg580-python3-3.13.13-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>

---

python313Packages.tilelang
<pre>  File &quot;/nix/store/qkdxij32l7qz7zna7kf1xgwa5c851h1w-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 603, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3m2hi1bd0fkl3g7pik1z4vlmb0p1wb41-python3-3.13.13-env/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/qkdxij32l7qz7zna7kf1xgwa5c851h1w-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/3m2hi1bd0fkl3g7pik1z4vlmb0p1wb41-python3-3.13.13-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/3m2hi1bd0fkl3g7pik1z4vlmb0p1wb41-python3-3.13.13-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3m2hi1bd0fkl3g7pik1z4vlmb0p1wb41-python3-3.13.13-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3m2hi1bd0fkl3g7pik1z4vlmb0p1wb41-python3-3.13.13-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>
