From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-core: 2.90.0 -> 2.92.0
Date: Sat, 17 Oct 2026 01:19:05 +0000
Message-ID: <551109.c6227869883@nixpkgs.nixlore.dev>
In-Reply-To: <551109@nixpkgs.nixlore.dev>
References: <551109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551109#issuecomment-6227869883
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551109`
Commit: `e3a9b824fe2878874bc57f3c06ec66ba70117e0c`

---
### `x86_64-linux`

  ❌ 14 packages failed to build:

- docling
- python313Packages.docling
- docling-serve
- python313Packages.docling-slim
- python313Packages.docling-mcp
- python314Packages.docling
- python314Packages.docling-mcp
- python313Packages.docling-jobkit
- python314Packages.docling-jobkit
- python313Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.docling-serve
- python314Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling

  ✅ 10 packages built:

- python313Packages.docling-ibm-models
- python313Packages.docling-core
- python313Packages.deepsearch-toolkit
- python313Packages.docling-parse
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.docling-parse
- python314Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling

---

python313Packages.docling-slim
<pre>    self._handle_pictures(

tests/test_backend_pptx.py::test_e2e_pptx_conversions
  /build/source/docling/backend/mspowerpoint_backend.py:1264: UserWarning: Skipping malformed picture shape: &quot;no relationship with key &#x27;rIdMissing999&#x27;&quot;
    self._handle_pictures(

tests/test_backend_pptx.py::test_e2e_pptx_conversions
  /build/source/docling/backend/mspowerpoint_backend.py:1264: UserWarning: Skipping malformed picture shape: &#x27;Part&#x27; object has no attribute &#x27;image&#x27;
    self._handle_pictures(

tests/test_backend_pptx.py::test_e2e_pptx_conversions
  /build/source/docling/backend/mspowerpoint_backend.py:1264: UserWarning: Skipping malformed picture shape: no embedded image
    self._handle_pictures(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_backend_html.py::test_e2e_html_conversions - AssertionError: export to md
FAILED tests/test_backend_epub.py::test_e2e_epub_conversions - AssertionError: export to markdown failed on tests/data/epub/groundtruth/ep...
FAILED tests/test_latex/test_basic.py::test_e2e_latex_conversions - AssertionError: Markdown export mismatch for tests/data/latex/sources/1706....
= 3 failed, 1228 passed, 49 skipped, 1 xfailed, 1 xpassed, 2737 warnings in 190.07s (0:03:10) =</pre>

python314Packages.docling-slim
<pre>    self._handle_pictures(

tests/test_backend_pptx.py::test_e2e_pptx_conversions
  /build/source/docling/backend/mspowerpoint_backend.py:1264: UserWarning: Skipping malformed picture shape: &quot;no relationship with key &#x27;rIdMissing999&#x27;&quot;
    self._handle_pictures(

tests/test_backend_pptx.py::test_e2e_pptx_conversions
  /build/source/docling/backend/mspowerpoint_backend.py:1264: UserWarning: Skipping malformed picture shape: &#x27;Part&#x27; object has no attribute &#x27;image&#x27;
    self._handle_pictures(

tests/test_backend_pptx.py::test_e2e_pptx_conversions
  /build/source/docling/backend/mspowerpoint_backend.py:1264: UserWarning: Skipping malformed picture shape: no embedded image
    self._handle_pictures(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_backend_html.py::test_e2e_html_conversions - AssertionError: export to md
FAILED tests/test_backend_epub.py::test_e2e_epub_conversions - AssertionError: export to markdown failed on tests/data/epub/groundtruth/ep...
FAILED tests/test_latex/test_basic.py::test_e2e_latex_conversions - AssertionError: Markdown export mismatch for tests/data/latex/sources/1706....
= 3 failed, 1228 passed, 49 skipped, 1 xfailed, 1 xpassed, 2737 warnings in 72.65s (0:01:12) =</pre>
