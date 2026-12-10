From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidfuzz-cpp: 3.3.5 -> 3.4.0
Date: Thu, 10 Dec 2026 05:54:43 +0000
Message-ID: <600136.c7576626909@nixpkgs.nixlore.dev>
In-Reply-To: <600136@nixpkgs.nixlore.dev>
References: <600136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600136#issuecomment-7576626909
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600136`
Commit: `c1dd061e32f68c1f2f2cfe68522d98162b6e65b5`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 10 packages failed to build:

- azure-cli-extensions.rdbms-connect
- angr-management
- frigate
- mycli
- python313Packages.deepface
- python313Packages.epitran
- python313Packages.panphon
- python314Packages.epitran
- python314Packages.panphon
- python314Packages.deepface

  ✅ 141 packages built:

- atomic-operator
- calibre-web
- creds
- carburetor
- gnome-pass-search-provider
- changedetection-io
- eyewitness
- gruut
- graphify
- ibus-engines.uniemoji
- instawow
- home-assistant-custom-components.closest_intent
- inventree-part-import
- knowsmore
- librelane
- minimax-mcp
- mokuro
- minuspod
- mealie
- mvt
- inventree
- osc-cli
- nocturne
- ossia-score
- pdfding
- apostrophe
- mov-cli
- poetry
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poeblix
- puddletag
- owocr
- pyradio
- poetryPlugins.poetry-plugin-export
- pynitrokey
- python313Packages.autofaiss
- python313Packages.cleo
- python313Packages.avwx-engine
- python313Packages.attacut
- python313Packages.comicapi
- portprotonqt
- python313Packages.codecarbon
- python313Packages.fire
- python313Packages.fuzzywuzzy
- python313Packages.edgartools
- python313Packages.gruut
- python313Packages.jarowinkler
- python313Packages.jiwer
- python313Packages.executorch
- python313Packages.levenshtein
- python313Packages.kfactory
- python313Packages.gdsfactory
- python313Packages.llama-stack-client
- python313Packages.nkdfu
- python313Packages.cltk
- python313Packages.pdf2docx
- python313Packages.pydeprecate
- python313Packages.rapidfuzz
- python313Packages.pynitrokey
- python313Packages.ssg
- python313Packages.pytorch-bench
- python313Packages.supervision
- paperless-ngx
- python313Packages.rigour
- python313Packages.torchao
- python313Packages.trackers
- python313Packages.manga-ocr
- python313Packages.stix2
- python313Packages.translate-toolkit
- python313Packages.syncedlyrics
- python313Packages.unsloth-zoo
- python313Packages.unsloth
- python313Packages.trytond
- python313Packages.videocr
- python313Packages.unstructured
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python313Packages.wiktextract
- python314Packages.autofaiss
- python314Packages.cleo
- python314Packages.avwx-engine
- python314Packages.attacut
- python314Packages.comicapi
- python314Packages.cltk
- python314Packages.edgartools
- python313Packages.thefuzz
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.executorch
- python314Packages.jarowinkler
- python314Packages.jiwer
- python314Packages.levenshtein
- python314Packages.gruut
- python314Packages.llama-stack-client
- python314Packages.nkdfu
- python314Packages.pdf2docx
- python314Packages.pydeprecate
- python314Packages.manga-ocr
- python314Packages.codecarbon
- python314Packages.rapidfuzz
- python314Packages.pynitrokey
- python314Packages.ssg
- python314Packages.stix2
- python314Packages.supervision
- python314Packages.syncedlyrics
- python314Packages.thefuzz
- python314Packages.torchao
- python314Packages.trackers
- python313Packages.unstructured-inference
- python314Packages.rigour
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.trytond
- python314Packages.pytorch-bench
- python314Packages.unstructured
- python314Packages.videocr
- python314Packages.weblate-language-data
- rapidfuzz-cpp
- python314Packages.unsloth
- python314Packages.unsloth-zoo
- python314Packages.wiktextract
- reproto
- streamrip
- streamcontroller
- python314Packages.unstructured-inference
- tractor
- spotdl
- trytond
- tauon
- typ2docx
- ulauncher
- rimsort
- whichllm
- wordbook
- xsstrike
- unstructured-api
- tandoor-recipes
- tts
- weblate

---

Error logs: `x86_64-linux`

mycli
<pre>adding &#x27;mycli/resources/completions/zsh/_mycli&#x27;
adding &#x27;mycli-2.20.0.dist-info/licenses/AUTHORS.rst&#x27;
adding &#x27;mycli-2.20.0.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;mycli-2.20.0.dist-info/METADATA&#x27;
adding &#x27;mycli-2.20.0.dist-info/WHEEL&#x27;
adding &#x27;mycli-2.20.0.dist-info/entry_points.txt&#x27;
adding &#x27;mycli-2.20.0.dist-info/top_level.txt&#x27;
adding &#x27;mycli-2.20.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built mycli-2.20.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mycli-2.20.0...OK
Repacking wheel as ./mycli-2.20.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mycli-2.20.0-py3-none-any.whl
  - pycryptodomex~=3.23.0 not satisfied by version 3.24.1</pre>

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
Ran 70 tests in 5.735s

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
Ran 72 tests in 6.184s

FAILED (failures=14, errors=4, skipped=2)</pre>
