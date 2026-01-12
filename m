From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silverbullet: 2.0.0 -> 2.3.0
Date: Mon, 12 Jan 2026 15:44:13 +0000
Message-ID: <478518.c3739216011@nixpkgs.nixlore.dev>
In-Reply-To: <478518@nixpkgs.nixlore.dev>
References: <478518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478518#issuecomment-3739216011
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478518`
Commit: `92e88084044b85e5ddee4952baf2cb4e80e5b67b`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- silverbullet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- silverbullet

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- silverbullet

---

Error logs: `aarch64-darwin`

silverbullet
<pre>  File &quot;/nix/store/m2hi47q6s1y3s2wv8bsphk6zqcxhwpi8-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 477, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/1lkql70f39fdj15vcmp3yjyyd7f9qivb-python3-3.13.11-env/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/m2hi47q6s1y3s2wv8bsphk6zqcxhwpi8-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/1lkql70f39fdj15vcmp3yjyyd7f9qivb-python3-3.13.11-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/1lkql70f39fdj15vcmp3yjyyd7f9qivb-python3-3.13.11-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/1lkql70f39fdj15vcmp3yjyyd7f9qivb-python3-3.13.11-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/1lkql70f39fdj15vcmp3yjyyd7f9qivb-python3-3.13.11-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>
