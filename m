From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract5: 5.5.4 -> 5.5.5
Date: Sun, 29 Nov 2026 17:35:19 +0000
Message-ID: <594586.c7259808562@nixpkgs.nixlore.dev>
In-Reply-To: <594586@nixpkgs.nixlore.dev>
References: <594586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594586#issuecomment-7259808562
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594586`
Commit: `30372d44a5cbfa1d9576f13d45ff4c37d890edaa`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 2 packages failed to build:

- scantpaper
- rayforge

  ✅ 98 packages built:

- ccextractor
- censor
- apvlv
- cardimpose
- gradia
- cosmic-reader
- invoice2data
- arcan
- arcan-all-wrapped
- cat9-wrapped
- arcan-wrapped
- durden-wrapped
- liteparse
- kcc
- mcomix
- miro
- crow-translate
- lue
- ocrodjvu
- kdePackages.skanpage
- kdePackages.spectacle
- pdfsandwich
- fastflix
- perlPackages.ImageOCRTesseract (perl5Packages.ImageOCRTesseract)
- pgsrip
- pipeworld-wrapped
- prio-wrapped
- plakativ
- ocrmypdf
- python313Packages.cardimpose
- linux-enable-ir-emitter
- howdy
- browsr
- python313Packages.llm-fragments-pdf
- python313Packages.llm-pdf-to-images
- python313Packages.ocrmypdf
- python313Packages.opencv4Full
- pdf-mcp
- gnome-frog
- python313Packages.pdf2docx
- python313Packages.pymupdf
- python313Packages.pymupdf4llm
- python313Packages.pytesseract
- python313Packages.pgsrip
- python313Packages.llama-index-readers-file
- python313Packages.tesserocr
- python313Packages.videocr
- python313Packages.llama-index-readers-s3
- python314Packages.cardimpose
- python313Packages.svgdigitizer
- python313Packages.layoutparser
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.layoutparser
- python313Packages.unstructured-inference
- python314Packages.ocrmypdf
- python314Packages.opencv4Full
- python314Packages.pdf2docx
- python314Packages.pgsrip
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python314Packages.pytesseract
- python314Packages.llm-pdf-to-images
- python314Packages.llm-fragments-pdf
- python314Packages.svgdigitizer
- python314Packages.tesserocr
- gimagereader
- python314Packages.videocr
- python314Packages.unstructured-inference
- gimagereader-qt
- python314Packages.argos-translate-files
- python313Packages.argos-translate-files
- tesseract (tesseract5)
- textsnatcher
- rlama
- termpdfpy
- tika
- python314Packages.libretranslate
- komikku
- whisp
- libretranslate
- xarcan
- wlr-utils
- python313Packages.libretranslate
- typ2docx
- tdarr
- newelle
- paperless-ngx
- waytator
- spamassassin
- evolution
- evolution-ews
- evolutionWithPlugins
- almanah
- python314Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld
- weblate
- unstructured-api

---

scantpaper
<pre>  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.10-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.92%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_1162_save_multipage_pdf.py::test_save_multipage_pdf_as_ps - AssertionError: ran post-save hook
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
FAILED scantpaper/tests/test_411_tesseract.py::test_tesseract_in_thread - AssertionError: Tesseract returned &quot;The&quot;
= 4 failed, 975 passed, 1 skipped, 5 xfailed, 837 warnings in 376.97s (0:06:16) =</pre>

rayforge
<pre>        scan_state = ops.state(flipped_scan_idx)
        assert scan_state is not None
        assert scan_state.power == pytest.approx(0.66)
        assert scan_state.feed_rate == pytest.approx(2000)

        # Verify the geometry and power values were flipped correctly
&gt;       assert ops.endpoint(move_idx) == pytest.approx(end_pt_overscan)
E       assert (35.0, 10.0, 0.0) == approx((15.0 ....0 ± 1.0e-12))
E
E         comparison failed. Mismatched elements: 1 / 3:
E         Max absolute difference: 20.0
E         Max relative difference: 0.5714285714285714
E         Index | Obtained | Expected
E         0     | 35.0     | 15.0 ± 1.5e-05

rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py:750: AssertionError
=========================== short test summary info ============================
FAILED rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py::test_run_optimization_with_unsplit_scanline - assert 10.0 == 0.0 ± 1.0e-12
FAILED rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py::test_run_optimization_with_overscan_and_flip_preserves_state - assert (35.0, 10.0, 0.0) == approx((15.0 ....0 ± 1.0e-12))
========== 2 failed, 6699 passed, 877 deselected in 353.36s (0:05:53) ==========</pre>
