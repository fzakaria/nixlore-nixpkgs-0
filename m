From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Fri, 08 May 2026 01:24:21 +0000
Message-ID: <513864.c4402513173@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-4402513173
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513864 --additional-package docusign.passthru.tests --additional-package python314Packages.pypdfium2.passthru.tests --additional-package pdfium.passthru.tests`
Commit: `10b22208ec21d925379f9253e73c61feb02a7615`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- docusign.passthru.tests

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist

  :white_check_mark: 73 packages built:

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
- paperless-ngx
- paperless-ngx.dist
- pdfding
- pdfding.dist
- pdfium
- pdfium-full
- pdfium-full.dev
- pdfium-v8
- pdfium-v8.dev
- pdfium.dev
- pdfium.passthru.tests.clang
- pdfium.passthru.tests.clang.dev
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
- python314Packages.pypdfium2.passthru.tests.cross
- python314Packages.pypdfium2.passthru.tests.cross.dist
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

  :fast_forward: 1 package marked as broken and skipped:

- docusign.passthru.tests

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist

  :white_check_mark: 68 packages built:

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
- paperless-ngx
- paperless-ngx.dist
- pdfding
- pdfding.dist
- pdfium
- pdfium-full
- pdfium-full.dev
- pdfium-v8
- pdfium-v8.dev
- pdfium.dev
- pdfium.passthru.tests.clang
- pdfium.passthru.tests.clang.dev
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
- python313Packages.pypdfium2 (python314Packages.pypdfium2.passthru.tests.cross)
- python313Packages.pypdfium2.dist (python314Packages.pypdfium2.passthru.tests.cross.dist)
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

  :fast_forward: 3 packages marked as broken and skipped:

- docusign.passthru.tests
- python314Packages.pypdfium2.passthru.tests.cross
- python314Packages.pypdfium2.passthru.tests.cross.dist

  :x: 14 packages failed to build:

- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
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

  :white_check_mark: 45 packages built:

- megacmd
- nixpkgs-manual
- pdfding
- pdfding.dist
- pdfium
- pdfium-full
- pdfium-full.dev
- pdfium-v8
- pdfium-v8.dev
- pdfium.dev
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
<pre>FileNotFoundError: [Errno 2] No such file or directory: &#x27;&quot;/build&quot;/.local&#x27;

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 722, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: &#x27;&quot;/build&quot;&#x27;

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.crewai-wrapped&quot;, line 6, in &lt;module&gt;
    from crewai.cli.cli import crewai
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/__init__.py&quot;, line 8, in &lt;module&gt;
    from crewai.agent.core import Agent
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/agent/__init__.py&quot;, line 1, in &lt;module&gt;
    from crewai.agent.core import Agent
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewa</pre>

python313Packages.zebrafy
<pre>E       Diff is 123693 characters long. Set self.maxDiff to None to see it.

tests/test_zebrafy_pdf.py:230: AssertionError
___________________ TestZebrafyPDF.test_pdf_to_zpl_rotation ____________________

self = &lt;tests.test_zebrafy_pdf.TestZebrafyPDF testMethod=test_pdf_to_zpl_rotation&gt;

    def test_pdf_to_zpl_rotation(self):
        &quot;&quot;&quot;Test PDF to ZPL with rotation.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_test_pdf, rotation=90).to_zpl()
&gt;       self.assertEqual(gf_zpl, self._read_static_file(&quot;test_pdf_rotation.zpl&quot;))
E       AssertionError: &#x27;^XA\[12466 chars]fffffdffffffffc619ffffffffffffffffffffffffffff[229906 chars]XZ\n&#x27; != &#x27;^XA\[12466 chars]ffffffffffffffc619ffffffffffffffffffffffffffff[229906 chars]XZ\n&#x27;

tests/test_zebrafy_pdf.py:245: AssertionError
__________________ TestZebrafyPDF.test_pdf_to_zpl_split_pages __________________

self = &lt;tests.test_zebrafy_pdf.TestZebrafyPDF testMethod=test_pdf_to_zpl_split_pages&gt;

    def test_pdf_to_zpl_split_pages(self):
        &quot;&quot;&quot;Test PDF to ZPL with split pages.</pre>

python314Packages.zebrafy
<pre>E       Diff is 123693 characters long. Set self.maxDiff to None to see it.

tests/test_zebrafy_pdf.py:230: AssertionError
___________________ TestZebrafyPDF.test_pdf_to_zpl_rotation ____________________

self = &lt;tests.test_zebrafy_pdf.TestZebrafyPDF testMethod=test_pdf_to_zpl_rotation&gt;

    def test_pdf_to_zpl_rotation(self):
        &quot;&quot;&quot;Test PDF to ZPL with rotation.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_test_pdf, rotation=90).to_zpl()
&gt;       self.assertEqual(gf_zpl, self._read_static_file(&quot;test_pdf_rotation.zpl&quot;))
E       AssertionError: &#x27;^XA\[12466 chars]fffffdffffffffc619ffffffffffffffffffffffffffff[229906 chars]XZ\n&#x27; != &#x27;^XA\[12466 chars]ffffffffffffffc619ffffffffffffffffffffffffffff[229906 chars]XZ\n&#x27;

tests/test_zebrafy_pdf.py:245: AssertionError
__________________ TestZebrafyPDF.test_pdf_to_zpl_split_pages __________________

self = &lt;tests.test_zebrafy_pdf.TestZebrafyPDF testMethod=test_pdf_to_zpl_split_pages&gt;

    def test_pdf_to_zpl_split_pages(self):
        &quot;&quot;&quot;Test PDF to ZPL with split pages.&quot;</pre>

---

Error logs: `aarch64-linux`

python313Packages.zebrafy
<pre>E       Diff is 123693 characters long. Set self.maxDiff to None to see it.

tests/test_zebrafy_pdf.py:230: AssertionError
___________________ TestZebrafyPDF.test_pdf_to_zpl_rotation ____________________

self = &lt;tests.test_zebrafy_pdf.TestZebrafyPDF testMethod=test_pdf_to_zpl_rotation&gt;

    def test_pdf_to_zpl_rotation(self):
        &quot;&quot;&quot;Test PDF to ZPL with rotation.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_test_pdf, rotation=90).to_zpl()
&gt;       self.assertEqual(gf_zpl, self._read_static_file(&quot;test_pdf_rotation.zpl&quot;))
E       AssertionError: &#x27;^XA\[12466 chars]fffffdffffffffc619ffffffffffffffffffffffffffff[229906 chars]XZ\n&#x27; != &#x27;^XA\[12466 chars]ffffffffffffffc619ffffffffffffffffffffffffffff[229906 chars]XZ\n&#x27;

tests/test_zebrafy_pdf.py:245: AssertionError
__________________ TestZebrafyPDF.test_pdf_to_zpl_split_pages __________________

self = &lt;tests.test_zebrafy_pdf.TestZebrafyPDF testMethod=test_pdf_to_zpl_split_pages&gt;

    def test_pdf_to_zpl_split_pages(self):
        &quot;&quot;&quot;Test PDF to ZPL wit</pre>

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
======================== 12 failed, 68 passed in 7.23s =========================</pre>

---

Error logs: `aarch64-darwin`

python313Packages.zebrafy
<pre>
tests/test_zebrafy_pdf.py:230: AssertionError
___________________ TestZebrafyPDF.test_pdf_to_zpl_rotation ____________________

self = &lt;tests.test_zebrafy_pdf.TestZebrafyPDF testMethod=test_pdf_to_zpl_rotation&gt;

    def test_pdf_to_zpl_rotation(self):
        &quot;&quot;&quot;Test PDF to ZPL with rotation.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_test_pdf, rotation=90).to_zpl()
&gt;       self.assertEqual(gf_zpl, self._read_static_file(&quot;test_pdf_rotation.zpl&quot;))
E       AssertionError: &#x27;^XA\[12466 chars]fffffdffffffffc619ffffffffffffffffffffffffffff[229906 chars]XZ\n&#x27; != &#x27;^XA\[12466 chars]ffffffffffffffc619ffffffffffffffffffffffffffff[229906 chars]XZ\n&#x27;

tests/test_zebrafy_pdf.py:245: AssertionError
__________________ TestZebrafyPDF.test_pdf_to_zpl_split_pages __________________

self = &lt;tests.test_zebrafy_pdf.TestZebrafyPDF testMethod=test_pdf_to_zpl_split_pages&gt;

    def test_pdf_to_zpl_split_pages(self):
        &quot;&quot;&quot;Test PDF to ZPL with split pages.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_t</pre>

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
======================== 12 failed, 68 passed in 2.68s =========================</pre>
