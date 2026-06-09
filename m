From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markitdown: refactor dependencies
Date: Tue, 09 Jun 2026 00:46:03 +0000
Message-ID: <522839.c4654914423@nixpkgs.nixlore.dev>
In-Reply-To: <522839@nixpkgs.nixlore.dev>
References: <522839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522839#issuecomment-4654914423
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522839`
Commit: `0b3a08f20049ee13cc23bc325f3a512ba7a9f0e9`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- alpaca
- convertx
- markitdown-mcp
- python313Packages.markitdown
- python314Packages.markitdown

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- alpaca
- convertx
- markitdown-mcp
- python313Packages.markitdown
- python314Packages.markitdown

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- markitdown-mcp
- python313Packages.markitdown
- python314Packages.markitdown

---

python313Packages.markitdown
<pre>FAILED tests/test_pdf_tables.py::TestPdfTableExtraction::test_receipt_pdf_extraction - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableExtraction::test_multipage_invoice_extraction - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableExtraction::test_academic_pdf_extraction - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableExtraction::test_scanned_pdf_handling - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableExtraction::test_movie_theater_booking_pdf_extraction - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_movie_theater_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_sparse_borderless_table_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_repair_multipage_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_receipt_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_academic_paper_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_medical_scan_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableMarkdownFormat::test_markdown_table_has_pipe_format - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableMarkdownFormat::test_markdown_table_columns_have_pipes - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_borderless_table_structure - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_multipage_invoice_table_structure - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_receipt_has_no_tables - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_scanned_pdf_no_tables - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_all_pdfs_table_rows_consistent - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_borderless_table_data_integrity - markitdown._exceptions.FileConversionException: File conversion failed afte...
========== 32 failed, 127 passed, 2 skipped, 175 deselected in 14.60s ==========</pre>

python314Packages.markitdown
<pre>FAILED tests/test_pdf_tables.py::TestPdfTableExtraction::test_receipt_pdf_extraction - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableExtraction::test_multipage_invoice_extraction - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableExtraction::test_academic_pdf_extraction - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableExtraction::test_scanned_pdf_handling - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableExtraction::test_movie_theater_booking_pdf_extraction - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_movie_theater_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_sparse_borderless_table_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_repair_multipage_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_receipt_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_academic_paper_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfFullOutputComparison::test_medical_scan_full_output - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableMarkdownFormat::test_markdown_table_has_pipe_format - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableMarkdownFormat::test_markdown_table_columns_have_pipes - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_borderless_table_structure - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_multipage_invoice_table_structure - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_receipt_has_no_tables - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_scanned_pdf_no_tables - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_all_pdfs_table_rows_consistent - markitdown._exceptions.FileConversionException: File conversion failed afte...
FAILED tests/test_pdf_tables.py::TestPdfTableStructureConsistency::test_borderless_table_data_integrity - markitdown._exceptions.FileConversionException: File conversion failed afte...
========== 32 failed, 127 passed, 2 skipped, 175 deselected in 14.78s ==========</pre>

---

python313Packages.markitdown
<pre>        pdf_path = os.path.join(TEST_FILES_DIR, &quot;test.pdf&quot;)

        if not os.path.exists(pdf_path):
            pytest.skip(f&quot;Test file not found: {pdf_path}&quot;)

&gt;       result = markitdown.convert(pdf_path)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_pdf_tables.py:589:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/3wdrrlwvq3ya9yqa16nym0mjzg0wc602-python3.13-markitdown-0.1.6/lib/python3.13/site-packages/markitdown/_markitdown.py:306: in convert
    return self.convert_local(source, stream_info=stream_info, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3wdrrlwvq3ya9yqa16nym0mjzg0wc602-python3.13-markitdown-0.1.6/lib/python3.13/site-packages/markitdown/_markitdown.py:360: in convert_local
    return self._convert(file_stream=fh, stream_info_guesses=guesses, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = &lt;markitdown._markitdown.MarkItDown object at 0x107d0b450&gt;
file_stream = &lt;_io.BufferedReader name=&#x27;/nix/var/nix/builds/nix-</pre>

python314Packages.markitdown
<pre>        expected_path = os.path.join(
            TEST_FILES_DIR,
            &quot;expected_outputs&quot;,
            &quot;MEDRPT-2024-PAT-3847_medical_report_scan.md&quot;,
        )

        if not os.path.exists(pdf_path):
            pytest.skip(f&quot;Test file not found: {pdf_path}&quot;)

        if not os.path.exists(expected_path):
            pytest.skip(f&quot;Expected output not found: {expected_path}&quot;)

&gt;       result = markitdown.convert(pdf_path)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_pdf_tables.py:968:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/p7jyfl2szjr30r62607ckdiy339l7yyf-python3.14-markitdown-0.1.6/lib/python3.14/site-packages/markitdown/_markitdown.py:306: in convert
    return self.convert_local(source, stream_info=stream_info, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^</pre>
