From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ocrmypdf: 17.4.2 -> 17.5.0
Date: Thu, 28 May 2026 04:42:51 +0000
Message-ID: <525079.c4560887777@nixpkgs.nixlore.dev>
In-Reply-To: <525079@nixpkgs.nixlore.dev>
References: <525079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525079#issuecomment-4560887777
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525079`
Commit: `74f657489f0fccf88c7df4ec104d8565d89f7873`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- scantpaper

  :white_check_mark: 2 packages built:

- ocrmypdf (python313Packages.ocrmypdf)
- python314Packages.ocrmypdf

---

scantpaper
<pre>FAILED scantpaper/tests/test_1111_save_pdf.py::test_save_pdf_with_downsample - AssertionError: downsampled PDF smaller than original
FAILED scantpaper/tests/test_1111_save_pdf.py::test_import_pdf_without_text_and_resave - subprocess.CalledProcessError: Command &#x27;[&#x27;pdfinfo&#x27;, &#x27;/build/tmp24kpqaa5.pdf...
FAILED scantpaper/tests/test_1162_save_multipage_pdf.py::test_save_multipage_pdf - subprocess.CalledProcessError: Command &#x27;[&#x27;pdffonts&#x27;, &#x27;/build/tmp7d1x1k1m.pd...
FAILED scantpaper/tests/test_1162_save_multipage_pdf.py::test_save_multipage_pdf_as_ps - AssertionError: non-empty postscript created
FAILED scantpaper/tests/test_1162_save_multipage_pdf.py::test_save_multipage_pdf_as_ps2 - AssertionError: non-empty postscript created
FAILED scantpaper/tests/test_1162_save_multipage_pdf.py::test_prepend_pdf - AssertionError: PDF prepended
FAILED scantpaper/tests/test_1162_save_multipage_pdf.py::test_append_pdf - AssertionError: PDF appended
FAILED scantpaper/tests/test_1162_save_multipage_pdf.py::test_prepend_with_space - AssertionError: PDF prepended
FAILED scantpaper/tests/test_1162_save_multipage_pdf.py::test_prepend_with_inverted_comma - AssertionError: PDF prepended
FAILED scantpaper/tests/test_1162_save_multipage_pdf.py::test_append_pdf_with_timestamp - AssertionError: PDF appended
FAILED scantpaper/tests/test_371_user_defined.py::test_udt_page_size - subprocess.CalledProcessError: Command &#x27;[&#x27;pdfinfo&#x27;, &#x27;/build/tmp287xpgnm.pdf...
FAILED scantpaper/tests/test_411_tesseract.py::test_tesseract_in_thread - AssertionError: Tesseract returned &quot;The&quot;
FAILED scantpaper/tests/test_51_process_chain.py::test_process_chain - AssertionError: display callback called for import, rotate, unpaper, tesseract
FAILED scantpaper/tests/test_7_canvas.py::test_canvas_no_stack_overflow - assert 0 == 1500
= 22 failed, 906 passed, 1 skipped, 5 xfailed, 65 warnings in 609.61s (0:10:09) =
Linearizing          ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 100% 100/100 0:00:00

Error running process &#x27;save_pdf&#x27;: [Errno 2] No such file or directory: &#x27;/build/tmpeywae8ys.pdf&#x27; -&gt; &#x27;/build/tmpeywae8ys.pdf.bak&#x27;
Scanning contents                                               0% 0/1 -:--:--
</pre>
