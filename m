From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cucumber-expressions: 20.1.0 -> 20.2.0
Date: Fri, 04 Dec 2026 18:29:58 +0000
Message-ID: <596728.c7420500373@nixpkgs.nixlore.dev>
In-Reply-To: <596728@nixpkgs.nixlore.dev>
References: <596728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596728#issuecomment-7420500373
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
- python313Packages.docling-serve
- python313Packages.docling-jobkit
- python313Packages.docling-slim
- python313Packages.llama-index-readers-docling

  ✅ 46 packages built:

- behave
- codechecker-unwrapped
- credsweeper
- codechecker
- lue
- open-terminal
- python313Packages.allure-behave
- python313Packages.behave
- docling
- python313Packages.cucumber-expressions
- python313Packages.credsweeper
- python313Packages.doclang
- docling-serve
- python313Packages.deepsearch-toolkit
- python313Packages.docling-parse
- kirocrew
- python313Packages.docling-core
- python313Packages.llama-index-node-parser-docling
- python313Packages.python-docx
- python313Packages.sarif-tools
- python313Packages.sismic
- python314Packages.allure-behave
- python314Packages.behave
- python313Packages.pdf2docx
- python314Packages.cucumber-expressions
- python314Packages.doclang
- adscan
- python314Packages.credsweeper
- python314Packages.docling
- python314Packages.deepsearch-toolkit
- python314Packages.docling-parse
- python314Packages.docling-slim
- python314Packages.docling-mcp
- python314Packages.docling-core
- python314Packages.pdf2docx
- python314Packages.llama-index-readers-docling
- python314Packages.python-docx
- python314Packages.sarif-tools
- python314Packages.sismic
- sarif-tools
- python314Packages.docling-jobkit
- python314Packages.llama-index-node-parser-docling
- python314Packages.docling-serve
- open-webui
- typ2docx
- unstructured-api

---

python313Packages.docling-slim
<pre>tests/test_pipeline_cache.py::test_subtype_in_base_typed_field_does_not_collide
tests/test_pipeline_cache.py::test_different_options_classes_do_not_collide
tests/test_pipeline_cache.py::test_default_pdf_pipeline_options_hash_validity
  /nix/store/parxnfxfkkm8i0nc2zz13m49k2wnmyh8-python3.13-pydantic-2.13.4/lib/python3.13/site-packages/pydantic/main.py:542: DeprecationWarning: `force_full_page_ocr` is deprecated; set `mode=OcrMode.FULL_PAGE` instead.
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
==== 1 failed, 4072 passed, 75 skipped, 2698 warnings in 882.80s (0:14:42) =====</pre>
