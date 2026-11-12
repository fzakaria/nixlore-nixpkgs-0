From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: 5.14.0 -> 5.15.1
Date: Thu, 12 Nov 2026 02:23:39 +0000
Message-ID: <585176.c6812520626@nixpkgs.nixlore.dev>
In-Reply-To: <585176@nixpkgs.nixlore.dev>
References: <585176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585176#issuecomment-6812520626
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585176 --additional-package python314Packages.pypdfium2.tests`
Commit: `005607d42905ab903d7edec4299f43ffd0048742`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- crewai
- python313Packages.crewai
- python314Packages.crewai
- scantpaper

  :white_check_mark: 1 test built:

- python314Packages.pypdfium2.tests.cross

  :white_check_mark: 55 packages built:

- aclpubcheck
- adscan
- alpaca
- cgt-calc
- convertx
- docling
- docling-serve
- hindsight-api-slim
- kirocrew
- markitdown
- markitdown-mcp
- ocrmypdf
- open-webui
- paperless-ngx
- pdfding
- pretix
- python313Packages.camelot
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.llama-index-readers-docling
- python313Packages.markitdown
- python313Packages.ocrmypdf
- python313Packages.opensfm
- python313Packages.paperless-ngx-erechnung
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.opensfm
- python314Packages.paperless-ngx-erechnung
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api
- xsser

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python313Packages.fpdf2
- python313Packages.ocrmypdf
- python314Packages.pypdfium2.tests.cross
- python314Packages.unstructured
- python314Packages.unstructured-client
- unstructured-api

  :white_check_mark: 40 packages built:

- aclpubcheck
- cgt-calc
- docling
- hindsight-api-slim
- kirocrew
- markitdown
- markitdown-mcp
- ocrmypdf
- open-webui
- paperless-ngx
- pdfding
- python313Packages.camelot
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.layoutparser
- python313Packages.llama-index-readers-docling
- python313Packages.markitdown
- python313Packages.paperless-ngx-erechnung
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.paperless-ngx-erechnung
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured-inference
- tocpdf

---

scantpaper
<pre>
scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.10-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.94%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 832 warnings in 273.50s (0:04:33) =</pre>

---

python313Packages.fpdf2
<pre>    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/errors/test_FPDF_errors.py::test_encoding_exception - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_init - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_arabic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_latin_only - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_recommended_fonts_for_script_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_font_recommendation_for_text - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_list_available_unicode_fonts - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_unicode_font_recommendation - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_arabic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_no_script - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_unicode_font_manager_with_real_fonts - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_script_detection_accuracy - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/html/test_html.py::test_bulleted_paragraphs - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
= 15 failed, 2425 passed, 2 skipped, 4 deselected, 1 xfailed, 18 warnings in 42.12s =</pre>

python314Packages.unstructured-client
<pre>
        config = _retries(status_codes=[&quot;5xx&quot;], initial_interval=1, max_interval=1)
        result = _send_with_retry(respond, config, async_mode)

&gt;       assert len(attempts) == (1 if stop else 2)
E       AssertionError: assert 1 == 2
E        +  where 1 = len([&lt;Request(&#x27;GET&#x27;, &#x27;http://test.invalid&#x27;)&gt;])

_test_unstructured_client/unit/test_retries.py:619: AssertionError
=============================== warnings summary ===============================
_test_unstructured_client/unit/test_split_pdf_async_behavior.py: 2 warnings
_test_unstructured_client/unit/test_split_pdf_hook.py: 13 warnings
  /nix/store/ar5hmw7l0izmm55fadllkhmp5nxmwsf5-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_config.py:51: DeprecationWarning: `verify=&lt;str&gt;` is deprecated. Use `verify=ssl.create_default_context(cafile=...)` or `verify=ssl.create_default_context(capath=...)` instead.
    warnings.warn(message, DeprecationWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED _test_unstructured_client/unit/test_retries.py::test_declared_retry_verdict[deeply-nested-False] - AssertionError: assert 1 == 2
FAILED _test_unstructured_client/unit/test_retries.py::test_declared_retry_verdict[deeply-nested-True] - AssertionError: assert 1 == 2
===== 2 failed, 369 passed, 78 deselected, 1 xfailed, 15 warnings in 7.61s =====</pre>
