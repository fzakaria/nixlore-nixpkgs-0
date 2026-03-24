From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.kilocode.kilo-code: add platform-specific binaries
Date: Tue, 24 Mar 2026 07:58:47 +0000
Message-ID: <502931.c4116138120@nixpkgs.nixlore.dev>
In-Reply-To: <502931@nixpkgs.nixlore.dev>
References: <502931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502931#issuecomment-4116138120
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502931`
Commit: [`88bb0f97d1e596c1c24b8f2f9448ba4d38805768`](https://github.com/NixOS/nixpkgs/commit/88bb0f97d1e596c1c24b8f2f9448ba4d38805768) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88bb0f97d1e596c1c24b8f2f9448ba4d38805768..pull/502931/head))
Merge: [`6023c1fc01d82696e9191b12ba0f87b40a0ff039`](https://github.com/NixOS/nixpkgs/commit/6023c1fc01d82696e9191b12ba0f87b40a0ff039)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/23478865592

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.kilocode.kilo-code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.kilocode.kilo-code

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- vscode-extensions.kilocode.kilo-code

---

Error logs: `x86_64-darwin`

vscode-extensions.kilocode.kilo-code
<pre>  File &quot;/nix/store/ib5dnb2xpp6v9xqvivq8qihqmwq8xlm4-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 603, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/d1skdp5jywxqgc7bwx224xn6smhj0rb2-python3-3.13.12-env/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/ib5dnb2xpp6v9xqvivq8qihqmwq8xlm4-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/d1skdp5jywxqgc7bwx224xn6smhj0rb2-python3-3.13.12-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/d1skdp5jywxqgc7bwx224xn6smhj0rb2-python3-3.13.12-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/d1skdp5jywxqgc7bwx224xn6smhj0rb2-python3-3.13.12-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/d1skdp5jywxqgc7bwx224xn6smhj0rb2-python3-3.13.12-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- vscode-extensions.kilocode.kilo-code

---

Error logs: `aarch64-darwin`

vscode-extensions.kilocode.kilo-code
<pre>  File &quot;/nix/store/wiv889sb9qysyw3f31lqdvll2svp9qki-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 603, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8h1sic30xl8pa17mizn3hk091yfmmmzv-python3-3.13.12-env/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/wiv889sb9qysyw3f31lqdvll2svp9qki-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/8h1sic30xl8pa17mizn3hk091yfmmmzv-python3-3.13.12-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/8h1sic30xl8pa17mizn3hk091yfmmmzv-python3-3.13.12-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8h1sic30xl8pa17mizn3hk091yfmmmzv-python3-3.13.12-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8h1sic30xl8pa17mizn3hk091yfmmmzv-python3-3.13.12-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>
