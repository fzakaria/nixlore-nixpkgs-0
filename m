From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cucumber-expressions: 20.1.0 -> 20.2.0
Date: Fri, 04 Dec 2026 19:15:45 +0000
Message-ID: <596728.c7421616286@nixpkgs.nixlore.dev>
In-Reply-To: <596728@nixpkgs.nixlore.dev>
References: <596728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596728#issuecomment-7421616286
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596728`
Commit: `44f8320a7c5b17a3d6394e3d07f5e0732dd1ebe3`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- adafruit-nrfutil
- python313Packages.paddleocr

  ❌ 6 packages failed to build:

- python313Packages.docling
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-serve
- python313Packages.llama-index-readers-docling
- python313Packages.docling-jobkit

  ✅ 46 packages built:

- behave
- codechecker
- codechecker-unwrapped
- credsweeper
- open-terminal
- lue
- python313Packages.allure-behave
- python313Packages.behave
- docling
- python313Packages.cucumber-expressions
- python313Packages.credsweeper
- python313Packages.doclang
- docling-serve
- kirocrew
- python313Packages.docling-parse
- python313Packages.deepsearch-toolkit
- python313Packages.docling-core
- python313Packages.pdf2docx
- python313Packages.python-docx
- python313Packages.sarif-tools
- python313Packages.sismic
- python314Packages.allure-behave
- python314Packages.behave
- python314Packages.credsweeper
- python314Packages.cucumber-expressions
- python314Packages.doclang
- python314Packages.docling
- python314Packages.docling-core
- python313Packages.llama-index-node-parser-docling
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.deepsearch-toolkit
- python314Packages.llama-index-node-parser-docling
- python314Packages.python-docx
- python314Packages.sarif-tools
- python314Packages.sismic
- sarif-tools
- python314Packages.pdf2docx
- adscan
- python314Packages.llama-index-readers-docling
- python314Packages.docling-jobkit
- open-webui
- typ2docx
- unstructured-api

---

python313Packages.docling-slim
<pre>tests/test_pipeline_cache.py::test_scalar_change_changes_hash
tests/test_pipeline_cache.py::test_subtype_in_base_typed_field_does_not_collide
tests/test_pipeline_cache.py::test_subtype_in_base_typed_field_does_not_collide
tests/test_pipeline_cache.py::test_different_options_classes_do_not_collide
tests/test_pipeline_cache.py::test_default_pdf_pipeline_options_hash_validity
  /nix/store/parxnfxfkkm8i0nc2zz13m49k2wnmyh8-python3.13-pydantic-2.13.4/lib/python3.13/site-packages/pydantic/main.py:542: DeprecationWarning: `force_full_page_ocr` is deprecated; set `mode=OcrMode.FULL_PAGE` instead.
    return self.__pydantic_serializer__.to_json(

tests/test_transformers_engine_stop_reason.py::test_each_row_reports_the_reason_of_the_stopper_that_ended_it
  /build/source/docling/models/utils/hf_stopping_criteria.py:48: UserWarning: Truncating the start/stop/step of slice. This is likely because of saved old models when the start/stop/step were larger.
    window = seq[-lb:]  # slicing handles lb &gt; len(seq)

tests/test_extraction.py::test_extraction_pipeline_failure_is_categorized
  /build/source/docling/datamodel/document.py:318: DeprecationWarning: DoclingParseV4DocumentBackend is deprecated; use ThreadedDoclingParseDocumentBackend instead.
    self._backend = backend(self, path_or_stream=path_or_stream)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_latex/test_basic.py::test_e2e_latex_conversions - AssertionError: Markdown export mismatch for tests/data/latex/sources/2310....
==== 1 failed, 4072 passed, 75 skipped, 2698 warnings in 701.73s (0:11:41) =====</pre>
