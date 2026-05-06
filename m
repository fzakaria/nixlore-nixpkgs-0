From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lupa: gate devendoring on meta.available
Date: Wed, 06 May 2026 19:53:32 +0000
Message-ID: <517405.c4391543372@nixpkgs.nixlore.dev>
In-Reply-To: <517405@nixpkgs.nixlore.dev>
References: <517405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517405#issuecomment-4391543372
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517405 --extra-nixpkgs-config '{  }'`
Commit: `4208ef5bf1f076a7b0dcc472700ee15c60f18522`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 44 packages built:

- ha-mcp
- ha-mcp.dist
- heretic (python313Packages.heretic-llm)
- heretic.dist (python313Packages.heretic-llm.dist)
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.lupa
- python313Packages.lupa.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.wikitextprocessor
- python313Packages.wikitextprocessor.dist
- python313Packages.wiktextract
- python313Packages.wiktextract.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist
- python314Packages.heretic-llm
- python314Packages.heretic-llm.dist
- python314Packages.lupa
- python314Packages.lupa.dist
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.optuna-dashboard.dist
- python314Packages.optuna.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pyannote-pipeline
- python314Packages.pyannote-pipeline.dist
- python314Packages.pymoo
- python314Packages.pymoo.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- python314Packages.wikitextprocessor
- python314Packages.wikitextprocessor.dist
- python314Packages.wiktextract
- python314Packages.wiktextract.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- mcp-nixos
- mcp-nixos.dist

  :white_check_mark: 54 packages built:

- ha-mcp
- ha-mcp.dist
- heretic (python313Packages.heretic-llm)
- heretic.dist (python313Packages.heretic-llm.dist)
- oterm
- oterm.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.lupa
- python313Packages.lupa.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.wikitextprocessor
- python313Packages.wikitextprocessor.dist
- python313Packages.wiktextract
- python313Packages.wiktextract.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist
- python314Packages.heretic-llm
- python314Packages.heretic-llm.dist
- python314Packages.lupa
- python314Packages.lupa.dist
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.optuna-dashboard.dist
- python314Packages.optuna.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pyannote-pipeline
- python314Packages.pyannote-pipeline.dist
- python314Packages.pymoo
- python314Packages.pymoo.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- python314Packages.wikitextprocessor
- python314Packages.wikitextprocessor.dist
- python314Packages.wiktextract
- python314Packages.wiktextract.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-linux`

mcp-nixos
<pre>        if text_file is None:
            pytest.skip(&quot;no small text file found in first store entry&quot;)

        result = await _store_read(text_file, 2000)
&gt;       assert &quot;Error&quot; not in result
E       AssertionError: assert &#x27;Error&#x27; not in &#x27;File: /nix/... return None&#x27;
E
E         &#x27;Error&#x27; is contained here:
E           File: /nix/store/z1pdwppy9nxf120i26mcm6x4hdz5ig8w-python3.13-click-8.3.1/lib/python3.13/site-packages/click/globals.py
E           Size: 1.9 KB
E
E           from __future__ import annotations
E           ...
E
E         ...Full output truncated (66 lines hidden), use &#x27;-vv&#x27; to show

tests/test_store.py:264: AssertionError
=========================== short test summary info ============================
FAILED tests/test_store.py::TestStoreReadTextFile::test_read_text_file - AssertionError: assert &#x27;Error&#x27; not in &#x27;File: /nix/... return None&#x27;
================= 1 failed, 282 passed, 1 deselected in 4.42s ==================</pre>
