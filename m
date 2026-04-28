From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Tue, 28 Apr 2026 03:41:16 +0000
Message-ID: <513864.c4332200239@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-4332200239
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513864 --additional-package pdfium.passthru.tests`
Commit: `69e9ee22e038dfcd12745c931cdf45b519c6043c`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 10 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- paperless-ngx
- paperless-ngx.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist

  :white_check_mark: 62 packages built:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- docuseal
- megacmd
- nixpkgs-manual
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- open-webui
- open-webui.dist
- pdfding
- pdfding.dist
- pdfium
- pdfium-v8
- pdfium.passthru.tests.clang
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
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- paperless-ngx
- paperless-ngx.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist

  :white_check_mark: 61 packages built:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- docuseal
- megacmd
- nixpkgs-manual
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- open-webui
- open-webui.dist
- pdfding
- pdfding.dist
- pdfium
- pdfium-v8
- pdfium.passthru.tests.clang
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
- python314Packages.unstructured.dist
- saber
- saber.debug
- saber.pubcache
- tocpdf
- tocpdf.dist

---
### `aarch64-darwin`

  :x: 15 packages failed to build:

- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfium-v8
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist

  :white_check_mark: 40 packages built:

- megacmd
- nixpkgs-manual
- pdfding
- pdfding.dist
- pdfium
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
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
- python314Packages.fpdf2
- python314Packages.fpdf2.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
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
- tocpdf
- tocpdf.dist
- unstructured-api

---

Error logs: `x86_64-linux`

crewai
<pre>    )
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/rag/chromadb/constants.py&quot;, line 11, in &lt;module&gt;
    DEFAULT_STORAGE_PATH: Final[str] = db_storage_path()
                                       ~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/utilities/paths.py&quot;, line 19, in db_storage_path
    data_dir.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 722, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: &#x27;&quot;&#x27;</pre>

python313Packages.zebrafy
<pre>
tests/test_zebrafy_pdf.py:235: AssertionError
____________________ TestZebrafyPDF.test_pdf_to_zpl_dpi_low ____________________

self = &lt;tests.test_zebrafy_pdf.TestZebrafyPDF testMethod=test_pdf_to_zpl_dpi_low&gt;

    def test_pdf_to_zpl_dpi_low(self):
        &quot;&quot;&quot;Test PDF to ZPL with low DPI.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_test_pdf, dpi=36).to_zpl()
&gt;       self.assertEqual(gf_zpl, self._read_static_file(&quot;test_pdf_low_dpi.zpl&quot;))
E       AssertionError: &#x27;^XA\[3468 chars]fffff5ffffffffffffffffffffffffffffffffffffffff[58326 chars]XZ\n&#x27; != &#x27;^XA\[3468 chars]fffff7ffffffffffffffffffffffffffffffffffffffff[58326 chars]XZ\n&#x27;
E       Diff is 123693 characters long. Set self.maxDiff to None to see it.

tests/test_zebrafy_pdf.py:230: AssertionError
___________________ TestZebrafyPDF.test_pdf_to_zpl_rotation ____________________

self = &lt;tests.test_zebrafy_pdf.TestZebrafyPDF testMethod=test_pdf_to_zpl_rotation&gt;

    def test_pdf_to_zpl_rotation(self):
        &quot;&quot;&quot;Test PDF </pre>

python314Packages.crewai
<pre>    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/crewai/rag/chromadb/constants.py&quot;, line 11, in &lt;module&gt;
    DEFAULT_STORAGE_PATH: Final[str] = db_storage_path()
                                       ~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/crewai/utilities/paths.py&quot;, line 19, in db_storage_path
    data_dir.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.14/pathlib/__init__.py&quot;, line 1015, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.14/pathlib/__init__.py&quot;, line 1015, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.14/pathlib/__init__.py&quot;, line 1015, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.14/pathlib/__init__.py&quot;, line 1011, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: &#x27;&quot;&#x27;</pre>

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
======================== 12 failed, 68 passed in 3.10s =========================</pre>

---

Error logs: `aarch64-linux`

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
======================== 12 failed, 68 passed in 7.23s =========================</pre>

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
======================== 12 failed, 68 passed in 7.37s =========================</pre>

---

Error logs: `aarch64-darwin`

pdfium-v8
<pre>2 warnings generated.
[234/2062] CC obj/third_party/zlib/zlib/gzread.o
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: unknown warning option &#x27;-Wno-unsafe-buffer-usage-in-static-sized-array&#x27;; did you mean &#x27;-Wno-unsafe-buffer-usage-in-container&#x27;? [-Wunknown-warning-option]
In file included from &lt;built-in&gt;:470:
&lt;command line&gt;:5:9: warning: &#x27;_LIBCPP_HARDENING_MODE&#x27; macro redefined [-Wmacro-redefined]
    5 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_NONE
      |         ^
&lt;command line&gt;:1:9: note: previous definition is here
    1 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_FAST
      |         ^
2 warnings generated.
[235/2062] CC obj/third_party/zlib/zlib/gzwrite.o
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: unknown warning option &#x27;-Wno-unsafe-buffer-usage-in-static-sized-array&#x27;; did you mean &#x27;-Wno-unsafe-buffer-usage-in-container&#x27;? [-Wunknown-warning-option]
In file included from &lt;built-in&gt;:470:
&lt;command line&gt;:5:9: warning: &#x27;_LIBCPP_HARDENING_MODE&#x27; macro redefined [-Wmacro-redefined]
    5 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_NONE
      |         ^
&lt;command line&gt;:1:9:</pre>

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
======================== 12 failed, 68 passed in 8.53s =========================</pre>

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
======================== 12 failed, 68 passed in 4.00s =========================</pre>
