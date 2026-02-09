From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] paperless-ngx: specify build-system, unpin django-auditlog and scikit-learn
Date: Mon, 09 Feb 2026 18:33:54 +0000
Message-ID: <488795.c3873289893@nixpkgs.nixlore.dev>
In-Reply-To: <488795@nixpkgs.nixlore.dev>
References: <488795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488795#issuecomment-3873289893
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488795`
Commit: `1da9866dbf973022b3b25a2eb0449048b2496a55`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

---

Error logs: `x86_64-linux`

paperless-ngx
<pre>FAILED src/paperless_tesseract/tests/test_parser.py::TestParser::test_skip_noarchive_notext - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParser::test_multi_page_pages_redo - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParser::test_multi_page_pages_skip - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParser::test_multi_page_tiff - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParser::test_multi_page_tiff_alpha - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParserFileTypes::test_bmp - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParserFileTypes::test_gif - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParserFileTypes::test_heic - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParserFileTypes::test_jpg - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParserFileTypes::test_tiff - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParser::test_with_form - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParser::test_with_form_error - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParserFileTypes::test_webp - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParser::test_with_form_error_notext - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/paperless_tesseract/tests/test_parser.py::TestParser::test_with_form_force - documents.parsers.ParseError: TypeError: ocr() missing 1 required positiona...
FAILED src/documents/tests/test_migration_archive_files.py::TestMigrateArchiveFiles::testArchiveFilesMigrated - AssertionError: 3 != 6
FAILED src/documents/tests/test_migration_archive_files.py::TestMigrateArchiveFiles::test_filenames - AssertionError: None != &#x27;0000004.pdf&#x27;
FAILED src/documents/tests/test_migration_archive_files.py::TestMigrateArchiveFilesWithFilenameFormat::testArchiveFilesMigrated - AssertionError: 3 != 6
FAILED src/documents/tests/test_migration_archive_files.py::TestMigrateArchiveFilesWithFilenameFormat::test_filenames - AssertionError: None != &#x27;none/clash.pdf&#x27;
69 failed, 1326 passed, 15 skipped, 120 warnings, 64 subtests passed in 1051.18s (0:17:31)</pre>
