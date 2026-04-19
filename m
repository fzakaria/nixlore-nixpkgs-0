From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfium-binaries-v8: 7734 -> 7749
Date: Sun, 19 Apr 2026 20:38:32 +0000
Message-ID: <503362.c4276769161@nixpkgs.nixlore.dev>
In-Reply-To: <503362@nixpkgs.nixlore.dev>
References: <503362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503362#issuecomment-4276769161
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503362`
Commit: `bb5f61972f61ecf586b82ba5720b72dc5d8b7dac`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist

  :white_check_mark: 65 packages built:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- docuseal
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- pdfding
- pdfding.dist
- pdfium-binaries
- pdfium-binaries-v8
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.unstructured.dist
- python314Packages.camelot
- python314Packages.camelot.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.fpdf2
- python314Packages.fpdf2.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pypdfium2
- python314Packages.pypdfium2.dist
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-client.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.unstructured.dist
- saber
- saber.debug
- saber.pubcache
- tocpdf
- tocpdf.dist
- unstructured-api

---

Error logs: `x86_64-linux`

python313Packages.zebrafy
<pre>        &quot;&quot;&quot;Test PDF to ZPL with set width and height.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_test_pdf, width=720, height=1280).to_zpl()
&gt;       self.assertEqual(gf_zpl, self._read_static_file(&quot;test_pdf_width_height.zpl&quot;))
E       AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27; != &#x27;^XA\[21671 chars]ffffc7fc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27;

tests/test_zebrafy_pdf.py:240: AssertionError
=========================== short test summary info ============================
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_ascii_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_b64_zpl - AssertionError: &#x27;^XA\[7952 chars]wYDAHn/jxHEQP58Z8c////////////////////////...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_default_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_z64_zpl - AssertionError: &#x27;^XA\[34 chars]ztvX+QG9d9J/jQ7LFA+rwGuRpn15sKQYZcm3ApqUtFib...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_high - AssertionError: &#x27;^XA\[47839 chars]e1fc7e07fff83ff0783ff81e0ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_low - AssertionError: &#x27;^XA\[3468 chars]fffff5ffffffffffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_rotation - AssertionError: &#x27;^XA\[12466 chars]fffffdffffffffc619fffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_split_pages - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_string_line_break - AssertionError: &#x27;^XA\[12207 chars]0c01e7fe3c471103f9f19f1cfffffffffffff\nff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_high - AssertionError: &#x27;^XA\[11604 chars]e3fffc003ffffc7f001001801ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_low - AssertionError: &#x27;^XA\[12539 chars]c3cff9ff9f9cfffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_width_height - AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001fffffffffffffffffffffff...
======================== 12 failed, 68 passed in 18.54s ========================</pre>

python314Packages.zebrafy
<pre>        &quot;&quot;&quot;Test PDF to ZPL with set width and height.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_test_pdf, width=720, height=1280).to_zpl()
&gt;       self.assertEqual(gf_zpl, self._read_static_file(&quot;test_pdf_width_height.zpl&quot;))
E       AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27; != &#x27;^XA\[21671 chars]ffffc7fc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27;

tests/test_zebrafy_pdf.py:240: AssertionError
=========================== short test summary info ============================
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_ascii_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_b64_zpl - AssertionError: &#x27;^XA\[7952 chars]wYDAHn/jxHEQP58Z8c////////////////////////...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_default_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_z64_zpl - AssertionError: &#x27;^XA\[34 chars]ztvX+QG9d9J/jQ7LFA+rwGuRpn15sKQYZcm3ApqUtFib...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_high - AssertionError: &#x27;^XA\[47839 chars]e1fc7e07fff83ff0783ff81e0ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_low - AssertionError: &#x27;^XA\[3468 chars]fffff5ffffffffffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_rotation - AssertionError: &#x27;^XA\[12466 chars]fffffdffffffffc619fffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_split_pages - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_string_line_break - AssertionError: &#x27;^XA\[12207 chars]0c01e7fe3c471103f9f19f1cfffffffffffff\nff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_high - AssertionError: &#x27;^XA\[11604 chars]e3fffc003ffffc7f001001801ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_low - AssertionError: &#x27;^XA\[12539 chars]c3cff9ff9f9cfffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_width_height - AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001fffffffffffffffffffffff...
======================== 12 failed, 68 passed in 16.76s ========================</pre>
