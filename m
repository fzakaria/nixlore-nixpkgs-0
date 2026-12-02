From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.levenshtein: 0.27.4 -> 0.27.5
Date: Wed, 02 Dec 2026 18:46:24 +0000
Message-ID: <577601.c7355131457@nixpkgs.nixlore.dev>
In-Reply-To: <577601@nixpkgs.nixlore.dev>
References: <577601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577601#issuecomment-7355131457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577601`
Commit: `ebaa18e04722d7afbb942e627af5cc1df7866ff8`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- babeldoc
- python313Packages.paddleocr

  ❌ 5 packages failed to build:

- angr-management
- python313Packages.epitran
- python313Packages.panphon
- python314Packages.epitran
- python314Packages.panphon

  ✅ 70 packages built:

- atomic-operator
- creds
- carburetor
- gnome-pass-search-provider
- ibus-engines.uniemoji
- inventree-part-import
- knowsmore
- eyewitness
- mokuro
- osc-cli
- minimax-mcp
- puddletag
- changedetection-io
- pynitrokey
- python313Packages.attacut
- python313Packages.autofaiss
- python313Packages.fire
- python313Packages.fuzzywuzzy
- python313Packages.levenshtein
- python313Packages.llama-stack-client
- python313Packages.manga-ocr
- python313Packages.nkdfu
- mov-cli
- python313Packages.executorch
- python313Packages.pydeprecate
- python313Packages.pdf2docx
- python313Packages.pynitrokey
- python313Packages.supervision
- python313Packages.thefuzz
- python313Packages.torchao
- python313Packages.trackers
- python313Packages.ssg
- python313Packages.trytond
- python313Packages.unsloth-zoo
- python313Packages.videocr
- python314Packages.attacut
- python314Packages.autofaiss
- owocr
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.levenshtein
- python313Packages.wiktextract
- python314Packages.llama-stack-client
- python314Packages.nkdfu
- python314Packages.pdf2docx
- python314Packages.manga-ocr
- python314Packages.pydeprecate
- python314Packages.ssg
- python314Packages.supervision
- python314Packages.thefuzz
- python313Packages.unsloth
- python314Packages.torchao
- python314Packages.pynitrokey
- apostrophe
- python314Packages.trytond
- python314Packages.executorch
- python314Packages.videocr
- python314Packages.unsloth
- python313Packages.deepface
- tractor
- python314Packages.wiktextract
- trytond
- python314Packages.trackers
- whichllm
- xsstrike
- python314Packages.unsloth-zoo
- typ2docx
- streamcontroller
- ulauncher
- tandoor-recipes

---

python313Packages.panphon
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/python3.13/test/test_support.py&quot;, line 874, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/python3.13/test/test_support.py&quot;, line 862, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 70 tests in 5.178s

FAILED (failures=14, errors=4, skipped=2)</pre>

python314Packages.panphon
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/test/test_support.py&quot;, line 901, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/test/test_support.py&quot;, line 889, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 72 tests in 5.345s

FAILED (failures=14, errors=4, skipped=2)</pre>
