From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lupa: devendor lua and luajit
Date: Thu, 30 Apr 2026 11:46:26 +0000
Message-ID: <514916.c4352176832@nixpkgs.nixlore.dev>
In-Reply-To: <514916@nixpkgs.nixlore.dev>
References: <514916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514916#issuecomment-4352176832
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514916`
Commit: `c7f98bc062015d4a1782f46c72469df280d43904`

---
### `x86_64-linux`

  :white_check_mark: 56 packages built:

- ha-mcp
- ha-mcp.dist
- heretic (python313Packages.heretic-llm)
- heretic.dist (python313Packages.heretic-llm.dist)
- mcp-nixos
- mcp-nixos.dist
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
### `x86_64-darwin`

  :x: 8 packages failed to build:

- python313Packages.wikitextprocessor
- python313Packages.wikitextprocessor.dist
- python313Packages.wiktextract
- python313Packages.wiktextract.dist
- python314Packages.wikitextprocessor
- python314Packages.wikitextprocessor.dist
- python314Packages.wiktextract
- python314Packages.wiktextract.dist

  :white_check_mark: 4 packages built:

- python313Packages.lupa
- python313Packages.lupa.dist
- python314Packages.lupa
- python314Packages.lupa.dist

---

Error logs: `x86_64-darwin`

python313Packages.wikitextprocessor
<pre>=================================== FAILURES ===================================
__________________________ WikiProcTests.test_expr29 ___________________________

self = &lt;test_wikiprocess.WikiProcTests testMethod=test_expr29&gt;

    def test_expr29(self):
&gt;       self.parserfn(&quot;{{#expr:cos.1}}&quot;, &quot;0.9950041652780258&quot;)

tests/test_wikiprocess.py:799:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/test_wikiprocess.py:56: in parserfn
    self.assertEqual(ret, expected_ret)
E   AssertionError: &#x27;0.9950041652780257&#x27; != &#x27;0.9950041652780258&#x27;
E   - 0.9950041652780257
E   ?                  ^
E   + 0.9950041652780258
E   ?                  ^
=========================== short test summary info ============================
FAILED tests/test_wikiprocess.py::WikiProcTests::test_expr29 - AssertionError: &#x27;0.9950041652780257&#x27; != &#x27;0.9950041652780258&#x27;
================= 1 failed, 976 passed, 3 deselected in 8.19s ==================</pre>

python314Packages.wikitextprocessor
<pre>=================================== FAILURES ===================================
__________________________ WikiProcTests.test_expr29 ___________________________

self = &lt;test_wikiprocess.WikiProcTests testMethod=test_expr29&gt;

    def test_expr29(self):
&gt;       self.parserfn(&quot;{{#expr:cos.1}}&quot;, &quot;0.9950041652780258&quot;)

tests/test_wikiprocess.py:799:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/test_wikiprocess.py:56: in parserfn
    self.assertEqual(ret, expected_ret)
E   AssertionError: &#x27;0.9950041652780257&#x27; != &#x27;0.9950041652780258&#x27;
E   - 0.9950041652780257
E   ?                  ^
E   + 0.9950041652780258
E   ?                  ^
=========================== short test summary info ============================
FAILED tests/test_wikiprocess.py::WikiProcTests::test_expr29 - AssertionError: &#x27;0.9950041652780257&#x27; != &#x27;0.9950041652780258&#x27;
================= 1 failed, 976 passed, 3 deselected in 8.18s ==================</pre>
