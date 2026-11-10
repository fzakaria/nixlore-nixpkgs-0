From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: 5.14.0 -> 5.15.1
Date: Tue, 10 Nov 2026 01:15:44 +0000
Message-ID: <585176.c6756067554@nixpkgs.nixlore.dev>
In-Reply-To: <585176@nixpkgs.nixlore.dev>
References: <585176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585176#issuecomment-6756067554
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585176`
Commit: `be1a4011db228b588ea007c6e63c7bb58f9e452d`

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- crewai
- docling
- docling-serve
- hindsight-api-slim
- python313Packages.crewai
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.llama-index-readers-docling
- python314Packages.crewai
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.llama-index-readers-docling
- scantpaper

  :white_check_mark: 39 packages built:

- aclpubcheck
- adscan
- alpaca
- cgt-calc
- convertx
- markitdown
- markitdown-mcp
- ocrmypdf
- open-webui
- paperless-ngx
- pdfding
- pretix
- python313Packages.camelot
- python313Packages.fpdf2
- python313Packages.layoutparser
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
- python314Packages.fpdf2
- python314Packages.layoutparser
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

Error logs: `x86_64-linux`

python313Packages.docling-slim
<pre>
tests/test_picture_description_rgb_conversion.py::test_picture_classifier_flattens_transparency_onto_white[rgba]
tests/test_picture_description_rgb_conversion.py::test_picture_classifier_flattens_transparency_onto_white[palette_trns]
  /build/source/docling/models/stages/picture_classifier/document_picture_classifier.py:195: DeprecationWarning: Field `annotations` is deprecated; use `meta` instead.
    item.annotations.append(

tests/test_rapid_ocr_lang.py: 19 warnings
tests/test_rapid_ocr_model.py: 7 warnings
tests/test_ocr_engine_language_mapping.py: 1 warning
  /build/source/docling/models/stages/ocr/rapid_ocr_model.py:686: DeprecationWarning: deprecated
    if self.options.rec_font_path is not None:

tests/test_transformers_engine_stop_reason.py::test_each_row_reports_the_reason_of_the_stopper_that_ended_it
  /build/source/docling/models/utils/hf_stopping_criteria.py:48: UserWarning: Truncating the start/stop/step of slice. This is likely because of saved old models when the start/stop/step were larger.
    window = seq[-lb:]  # slicing handles lb &gt; len(seq)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_latex/test_basic.py::test_e2e_latex_conversions - AssertionError: Markdown export mismatch for tests/data/latex/sources/2310....
==== 1 failed, 4072 passed, 75 skipped, 9394 warnings in 280.01s (0:04:40) =====</pre>

python314Packages.docling-slim
<pre>tests/test_pipeline_cache.py::test_subtype_in_base_typed_field_does_not_collide
tests/test_pipeline_cache.py::test_subtype_in_base_typed_field_does_not_collide
  /nix/store/8nfa1vnwi7s1m1cdl1l5821127xafxgc-python3.14-pydantic-2.13.4/lib/python3.14/site-packages/pydantic/main.py:542: DeprecationWarning: `force_full_page_ocr` is deprecated; set `mode=OcrMode.FULL_PAGE` instead.
    return self.__pydantic_serializer__.to_json(

tests/test_rapid_ocr_lang.py: 19 warnings
tests/test_rapid_ocr_model.py: 7 warnings
tests/test_ocr_engine_language_mapping.py: 1 warning
  /build/source/docling/models/stages/ocr/rapid_ocr_model.py:686: DeprecationWarning: deprecated
    if self.options.rec_font_path is not None:

tests/test_transformers_engine_stop_reason.py::test_each_row_reports_the_reason_of_the_stopper_that_ended_it
  /build/source/docling/models/utils/hf_stopping_criteria.py:48: UserWarning: Truncating the start/stop/step of slice. This is likely because of saved old models when the start/stop/step were larger.
    window = seq[-lb:]  # slicing handles lb &gt; len(seq)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_video_frame_sampling.py::test_runner_stops_decode_at_time_limit - AssertionError: assert bytearray(b&#x27;&#x27;)
FAILED tests/test_latex/test_basic.py::test_e2e_latex_conversions - AssertionError: Markdown export mismatch for tests/data/latex/sources/2305....
==== 2 failed, 4071 passed, 75 skipped, 9394 warnings in 358.82s (0:05:58) =====</pre>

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
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 862 warnings in 442.44s (0:07:22) =</pre>
