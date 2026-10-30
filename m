From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] python3Packages.fastmcp: apply upstream teardown fix for anyio >= 4.14
Date: Fri, 30 Oct 2026 03:51:31 +0000
Message-ID: <580411.c6514520472@nixpkgs.nixlore.dev>
In-Reply-To: <580411@nixpkgs.nixlore.dev>
References: <580411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580411#issuecomment-6514520472
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580411`
Commit: `3185a694a7ebcd6793ff405b3d3ef227fbf95589`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mcp-nixos

  :white_check_mark: 3 packages built:

- ha-mcp
- oterm
- python313Packages.fastmcp

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mcp-nixos

  :white_check_mark: 3 packages built:

- ha-mcp
- oterm
- python313Packages.fastmcp

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- ha-mcp
- mcp-nixos
- oterm
- python313Packages.fastmcp

---

mcp-nixos
<pre>        if text_file is None:
            pytest.skip(&quot;no small text file found in first store entry&quot;)

        result = await _store_read(text_file, 2000)
&gt;       assert &quot;Error&quot; not in result
E       AssertionError: assert &#x27;Error&#x27; not in &#x27;File: /nix/...eturn-value]&#x27;
E
E         &#x27;Error&#x27; is contained here:
E           File: /nix/store/2zxglqw76694vxnn33h9yw41bfw0q640-python3.13-jaraco-classes-3.4.0/lib/python3.13/site-packages/jaraco/classes/properties.py
E           Size: 6.0 KB
E
E           from __future__ import annotations
E           ...
E
E         ...Full output truncated (240 lines hidden), use &#x27;-vv&#x27; to show

tests/test_store.py:264: AssertionError
=========================== short test summary info ============================
FAILED tests/test_store.py::TestStoreReadTextFile::test_read_text_file - AssertionError: assert &#x27;Error&#x27; not in &#x27;File: /nix/...eturn-value]&#x27;
================= 1 failed, 282 passed, 1 deselected in 2.65s ==================</pre>

---

mcp-nixos
<pre>        if text_file is None:
            pytest.skip(&quot;no small text file found in first store entry&quot;)

        result = await _store_read(text_file, 2000)
&gt;       assert &quot;Error&quot; not in result
E       AssertionError: assert &#x27;Error&#x27; not in &#x27;File: /nix/...rn str(hint)&#x27;
E
E         &#x27;Error&#x27; is contained here:
E           File: /nix/store/n87bg27waxc9kyb7991i80zhn2qd9srr-python3.13-cyclopts-4.10.2/lib/python3.13/site-packages/cyclopts/annotations.py
E           Size: 6.2 KB
E
E           import inspect
E           import sys...
E
E         ...Full output truncated (220 lines hidden), use &#x27;-vv&#x27; to show

tests/test_store.py:264: AssertionError
=========================== short test summary info ============================
FAILED tests/test_store.py::TestStoreReadTextFile::test_read_text_file - AssertionError: assert &#x27;Error&#x27; not in &#x27;File: /nix/...rn str(hint)&#x27;
================= 1 failed, 282 passed, 1 deselected in 4.03s ==================</pre>
