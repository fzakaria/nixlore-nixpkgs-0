From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.21.3 -> 6.21.4
Date: Sat, 31 Oct 2026 20:35:07 +0000
Message-ID: <580153.c6548802375@nixpkgs.nixlore.dev>
In-Reply-To: <580153@nixpkgs.nixlore.dev>
References: <580153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580153#issuecomment-6548802375
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580153`
Commit: `04f047f000271ef80fe69c260a27d2df254d0acd`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml

  ❌ 8 packages failed to build:

- cai
- froide-govplan
- froide
- pdfalyzer
- paperless-ngx
- python314Packages.ocrmypdf
- scantpaper
- typ2docx

  ✅ 121 packages built:

- cewler
- diffoscopeMinimal
- calibre-web
- comic-mandown
- docling
- docling-serve
- komikku
- inventree
- maigret
- mdbook-pdf-outline
- md2pdf
- home-assistant-custom-components.waste_collection_schedule
- litellm
- ocrmypdf
- parsedmarc
- pdfposter
- pdfding
- odoo18
- python313Packages.camelot
- newelle
- python313Packages.comicon
- pretix
- python313Packages.django-filingcabinet
- python313Packages.docling
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.extract-msg
- python313Packages.drafthorse
- python313Packages.fpdf2
- python313Packages.html2pdf4doc
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.mail-parser
- python313Packages.mailsuite
- python313Packages.mandown
- python313Packages.md2pdf
- python313Packages.ocrmypdf
- python313Packages.opensfm
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-file
- python313Packages.pypdf
- python313Packages.llama-index-readers-s3
- python313Packages.ratarmountcore
- python313Packages.ratarmount
- python313Packages.unstructured-client
- python313Packages.parsedmarc
- python313Packages.xml2rfc
- python314Packages.camelot
- python314Packages.comicon
- python313Packages.unstructured
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python313Packages.xhtml2pdf
- python314Packages.drafthorse
- python314Packages.extract-msg
- python314Packages.fpdf2
- python314Packages.html2pdf4doc
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.mail-parser
- python313Packages.pymisp
- python314Packages.mandown
- python314Packages.md2pdf
- python314Packages.mailsuite
- python314Packages.django-filingcabinet
- python314Packages.opensfm
- python314Packages.parsedmarc
- python314Packages.pypdf
- python314Packages.ratarmount
- python314Packages.ratarmountcore
- python314Packages.llama-index-readers-docling
- python314Packages.pymisp
- python314Packages.xhtml2pdf
- python314Packages.unstructured-client
- python314Packages.unstructured
- ratarmount
- python314Packages.xml2rfc
- render50
- rayforge
- python314Packages.otter-grader
- sasview
- strictdoc
- tests.dotnet.final-attrs.check-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.output-matches-const
- python313Packages.otter-grader
- xnlinkfinder
- tests.dotnet.final-attrs.override-modifies-output
- xsser
- tocpdf
- xml2rfc
- unstructured-api

---

Error logs: `x86_64-linux`

cai
<pre>
tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:806: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    def __setattr__(self, name, value):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:806: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    def __setattr__(self, name, value):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
================== 1 failed, 723 passed, 7 warnings in 19.69s ==================

Total CAI Session Cost: $0.000000</pre>

pdfalyzer
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/jrhfabri0yb6w03dm0d7n7n9jzczb421-pdfalyzer-1.19.6/lib/python3.14/site-packages/pdfalyzer/__init__.py&quot;, line 17, in &lt;module&gt;
    from pdfalyzer.output.pdfalyzer_presenter import PdfalyzerPresenter
  File &quot;/nix/store/jrhfabri0yb6w03dm0d7n7n9jzczb421-pdfalyzer-1.19.6/lib/python3.14/site-packages/pdfalyzer/output/pdfalyzer_presenter.py&quot;, line 33, in &lt;module&gt;
    from pdfalyzer.pdfalyzer import Pdfalyzer
  File &quot;/nix/store/jrhfabri0yb6w03dm0d7n7n9jzczb421-pdfalyzer-1.19.6/lib/python3.14/site-packages/pdfalyzer/pdfalyzer.py&quot;, line 27, in &lt;module&gt;
    from pdfalyzer.font_info import FontInfo
  File &quot;/nix/store/jrhfabri0yb6w03dm0d7n7n9jzczb421-pdfalyzer-1.19.6/lib/python3.14/site-packages/pdfalyzer/font_info.py&quot;, line 9, in &lt;module&gt;
    from pypdf._font import Font, FontDescriptor
ModuleNotFoundError: No module named &#x27;pypdf._font&#x27;</pre>

python314Packages.ocrmypdf
<pre>        # scaling in the number of objects/pages) would be many times slower,
        # not just somewhat slower. 20 s gives generous headroom for slow,
        # shared CI runners (observed 6.7 s on ubuntu-22.04/py3.13) while still
        # catching that kind of regression.
&gt;       assert elapsed &lt; 20.0, f&quot;validation took {elapsed:.1f} s&quot;
E       AssertionError: validation took 20.4 s
E       assert 20.398532460909337 &lt; 20.0

tests/test_pdfa_internal.py:162: AssertionError
---------------------------- Captured stderr setup -----------------------------
Scanning contents    ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 100% 1/1 0:00:00
OCR                  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 100% 1/1 0:00:00
Linearizing          ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 100% 100/100 0:00:00
Recompressing JPEGs  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   0% 0/0 -:--:--
Deflating JPEGs      ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   0% 0/0 -:--:--
JBIG2                ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   0% 0/0 -:--:--
=========================== short test summary info ============================
FAILED tests/test_pdfa_internal.py::test_validation_performance - AssertionError: validation took 20.4 s
assert 20.398532460909337 &lt; 20.0
====== 1 failed, 1956 passed, 235 skipped, 3 xfailed in 824.30s (0:13:44) ======</pre>

typ2docx
<pre>   Compiling typ2docx v0.8.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 17m 16s
📦 Including files matching &quot;convert.py&quot;
📦 Including files matching &quot;export.js&quot;
📦 Including files matching &quot;main.py&quot;
📦 Including files matching &quot;merge.ps1&quot;
📦 Including files matching &quot;merge.sh&quot;
📦 Including files matching &quot;merge.xslt&quot;
📦 Including files matching &quot;pdfservices.py&quot;
📦 Including files matching &quot;preamble.typ&quot;
📦 Including files matching &quot;saxon.py&quot;
📦 Including files matching &quot;typ2docx.js&quot;
📦 Including files matching &quot;utils.py&quot;
📦 Built wheel for CPython 3.14 to /build/source/dist/typ2docx-0.8.0-cp314-cp314-linux_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 17 minutes 20 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for typ2docx-0.8.0-cp314-cp314-linux_x86_64.whl
  - click not installed</pre>
