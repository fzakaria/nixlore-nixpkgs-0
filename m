From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Fri, 03 Apr 2026 23:51:12 +0000
Message-ID: <506426.c4185693796@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426#issuecomment-4185693796
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506426`
Commit: `0b5dfaa05930af79a65fc899ec5de20d9a4e1949`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-jobkit.dist
- python314Packages.docling-mcp
- python314Packages.docling-mcp.dist
- python314Packages.docling-serve
- python314Packages.docling-serve.dist
- python314Packages.docling.dist

  :white_check_mark: 8 packages built:

- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist
- python314Packages.docling-parse
- python314Packages.docling-parse.dist

---

Error logs: `x86_64-linux`

docling
<pre>FAILED tests/test_asr_pipeline.py::test_native_init_with_artifacts_path_and_device_logging - ImportError: whisper is not installed. Please install it via `pip install openai-whisper` or do `uv sync --extra asr`.
FAILED tests/test_asr_pipeline.py::test_native_run_success_with_bytesio_builds_document - ImportError: whisper is not installed. Please install it via `pip install openai-whisper` or do `uv sync --extra asr`.
FAILED tests/test_asr_pipeline.py::test_native_run_failure_sets_status - ImportError: whisper is not installed. Please install it via `pip install openai-whisper` or do `uv sync --extra asr`.
FAILED tests/test_backend_msword.py::test_e2e_docx_conversions - AssertionError: export to markdown failed on tests/data/groundtruth/docling_v2/drawingml.docx
assert False
 +  where False = verify_export(&#x27;Text 2\n\nText 1&#x27;, (&#x27;tests/data/groundtruth/docling_v2/drawingml.docx&#x27; + &#x27;.md&#x27;), generate=False)
 +    where &#x27;tests/data/groundtruth/docling_v2/drawingml.docx&#x27; = str(PosixPath(&#x27;tests/data/groundtruth/docling_v2/drawingml.docx&#x27;))
FAILED tests/test_backend_pdfium.py::test_get_text_from_rect_rotated - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_backend_xbrl.py::test_e2e_xbrl_conversions - ImportError: The &#x27;arelle-release&#x27; package is required to process XBRL documents. Please install it using `pip install &#x27;docling[xbrl]&#x27;`
FAILED tests/test_conversion_result_json.py::test_conversion_result_json_roundtrip_string - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_failed_pages.py::test_normal_pages_all_present - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_failed_pages.py::test_failed_pages_added_to_document_1page - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_failed_pages.py::test_failed_pages_added_to_document_2pages - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_failed_pages.py::test_failed_pages_have_size_info - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_failed_pages.py::test_errors_recorded_for_failed_pages - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_options.py::test_document_timeout - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_options.py::test_pipeline_cache_after_initialize - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_pdf_password.py::test_get_text_from_rect[PyPdfium] - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_pdf_password.py::test_get_text_from_rect[DoclingParse] - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
= 19 failed, 313 passed, 8 skipped, 25 deselected, 1 xfailed, 1 xpassed, 17 warnings in 103.61s (0:01:43) =</pre>

python314Packages.docling
<pre>FAILED tests/test_asr_pipeline.py::test_native_init_with_artifacts_path_and_device_logging - ImportError: whisper is not installed. Unfortunately its dependencies are not yet available for Python 3.14.
FAILED tests/test_asr_pipeline.py::test_native_run_success_with_bytesio_builds_document - ImportError: whisper is not installed. Unfortunately its dependencies are not yet available for Python 3.14.
FAILED tests/test_asr_pipeline.py::test_native_run_failure_sets_status - ImportError: whisper is not installed. Unfortunately its dependencies are not yet available for Python 3.14.
FAILED tests/test_backend_msword.py::test_e2e_docx_conversions - AssertionError: export to markdown failed on tests/data/groundtruth/docling_v2/drawingml.docx
assert False
 +  where False = verify_export(&#x27;Text 2\n\nText 1&#x27;, (&#x27;tests/data/groundtruth/docling_v2/drawingml.docx&#x27; + &#x27;.md&#x27;), generate=False)
 +    where &#x27;tests/data/groundtruth/docling_v2/drawingml.docx&#x27; = str(PosixPath(&#x27;tests/data/groundtruth/docling_v2/drawingml.docx&#x27;))
FAILED tests/test_backend_pdfium.py::test_get_text_from_rect_rotated - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_backend_xbrl.py::test_e2e_xbrl_conversions - ImportError: The &#x27;arelle-release&#x27; package is required to process XBRL documents. Please install it using `pip install &#x27;docling[xbrl]&#x27;`
FAILED tests/test_conversion_result_json.py::test_conversion_result_json_roundtrip_string - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_failed_pages.py::test_normal_pages_all_present - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_failed_pages.py::test_failed_pages_added_to_document_1page - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_failed_pages.py::test_failed_pages_added_to_document_2pages - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_failed_pages.py::test_failed_pages_have_size_info - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_failed_pages.py::test_errors_recorded_for_failed_pages - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_options.py::test_document_timeout - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_options.py::test_pipeline_cache_after_initialize - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_pdf_password.py::test_get_text_from_rect[PyPdfium] - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_pdf_password.py::test_get_text_from_rect[DoclingParse] - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
= 19 failed, 313 passed, 8 skipped, 25 deselected, 1 xfailed, 1 xpassed, 17 warnings in 108.01s (0:01:48) =</pre>
