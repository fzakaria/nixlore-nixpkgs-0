From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urdf-viz: init at 0.46.1
Date: Sun, 14 Dec 2025 17:55:23 +0000
Message-ID: <470290.c3651760130@nixpkgs.nixlore.dev>
In-Reply-To: <470290@nixpkgs.nixlore.dev>
References: <470290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470290#issuecomment-3651760130
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#470290](https://github.com/NixOS/nixpkgs/pull/470290)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470290`
Commit: [`0d65ac78db09053c9bcb4678e89ff4017a479cee`](https://github.com/NixOS/nixpkgs/commit/0d65ac78db09053c9bcb4678e89ff4017a479cee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d65ac78db09053c9bcb4678e89ff4017a479cee..pull/470290/head))
Merge: [`8e4eedc81978ca01b4900adfde869689c570efc4`](https://github.com/NixOS/nixpkgs/commit/8e4eedc81978ca01b4900adfde869689c570efc4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20211727232

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470290-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/081i7z5a9qgh1b35wb5x0kzxhmr2ydvw-urdf-viz-0.46.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470290-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7i3krmfncgvv5jsk06dvjpy9ifkfh8qp-urdf-viz-0.46.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- urdf-viz

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- urdf-viz

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- urdf-viz

---

Error logs: `x86_64-darwin`

urdf-viz
<pre>  File &quot;/nix/store/nrl9dw7h3gpzw3xp26n64g58q06pq4jc-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 477, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4i4k841x3z32xw2vl9k4sv00c4vd90ba-python3-3.13.9-env/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/nrl9dw7h3gpzw3xp26n64g58q06pq4jc-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/4i4k841x3z32xw2vl9k4sv00c4vd90ba-python3-3.13.9-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/4i4k841x3z32xw2vl9k4sv00c4vd90ba-python3-3.13.9-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4i4k841x3z32xw2vl9k4sv00c4vd90ba-python3-3.13.9-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4i4k841x3z32xw2vl9k4sv00c4vd90ba-python3-3.13.9-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- urdf-viz

---

Error logs: `aarch64-darwin`

urdf-viz
<pre>  File &quot;/nix/store/d5nm2x00kmm7h7m52yk3fkb0agjyigyq-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 477, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/iw7dbfch36gz3wbdc1qjp67mfd9m44ci-python3-3.13.9-env/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/d5nm2x00kmm7h7m52yk3fkb0agjyigyq-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/iw7dbfch36gz3wbdc1qjp67mfd9m44ci-python3-3.13.9-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/iw7dbfch36gz3wbdc1qjp67mfd9m44ci-python3-3.13.9-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/iw7dbfch36gz3wbdc1qjp67mfd9m44ci-python3-3.13.9-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/iw7dbfch36gz3wbdc1qjp67mfd9m44ci-python3-3.13.9-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>
