From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.5 -> 2.2.0.1, build from source, add update script
Date: Wed, 10 Dec 2025 23:55:18 +0000
Message-ID: <467649.c3639420054@nixpkgs.nixlore.dev>
In-Reply-To: <467649@nixpkgs.nixlore.dev>
References: <467649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467649#issuecomment-3639420054
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467649`
Commit: [`436d1187e0079d5905c331a3b656ed621b6b8ba0`](https://github.com/NixOS/nixpkgs/commit/436d1187e0079d5905c331a3b656ed621b6b8ba0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/436d1187e0079d5905c331a3b656ed621b6b8ba0..pull/467649/head))
Merge: [`2555d66fe1ea489519f5252142ef4df9c0ff7eeb`](https://github.com/NixOS/nixpkgs/commit/2555d66fe1ea489519f5252142ef4df9c0ff7eeb)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/20116711894

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- duplicati

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- duplicati

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- duplicati

---

Error logs: `x86_64-darwin`

duplicati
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
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- duplicati

---

Error logs: `aarch64-darwin`

duplicati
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
