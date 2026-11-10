From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.pypdf: 6.21.4 -> 7.0.0
Date: Tue, 10 Nov 2026 19:07:05 +0000
Message-ID: <586304.c6776628781@nixpkgs.nixlore.dev>
In-Reply-To: <586304@nixpkgs.nixlore.dev>
References: <586304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586304#issuecomment-6776628781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586304`
Commit: `679406e97e891e33057dcfcd889a791bb21aad12`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- cewler
- maigret
- pretix
- python313Packages.xhtml2pdf
- python314Packages.opensfm
- python314Packages.xhtml2pdf
- sasview
- scantpaper

  :white_check_mark: 90 packages built:

- calibre-web
- comic-mandown
- diffoscope
- diffoscopeMinimal
- froide
- froide-govplan
- home-assistant-custom-components.waste_collection_schedule
- inventree
- komikku
- litellm
- md2pdf
- mdbook-pdf-outline
- newelle
- ocrmypdf (python313Packages.ocrmypdf)
- odoo18
- open-webui
- paperless-ngx
- pdfding
- pdfposter
- python313Packages.camelot
- python313Packages.comicon
- python313Packages.django-filingcabinet
- python313Packages.drafthorse
- python313Packages.fpdf2
- python313Packages.html2pdf4doc
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.mandown
- python313Packages.md2pdf
- python313Packages.ocrmypdf_16
- python313Packages.opensfm
- python313Packages.otter-grader
- python313Packages.pypdf
- python313Packages.unstructured
- python313Packages.unstructured-client
- xml2rfc (python313Packages.xml2rfc)
- python314Packages.camelot
- python314Packages.comicon
- python314Packages.django-filingcabinet
- python314Packages.drafthorse
- python314Packages.fpdf2
- python314Packages.html2pdf4doc
- python314Packages.mandown
- python314Packages.md2pdf
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16
- python314Packages.otter-grader
- python314Packages.pypdf
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.xml2rfc
- render50
- strictdoc
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- tocpdf
- typ2docx
- unstructured-api
- xnlinkfinder

---

Error logs: `x86_64-linux`

python313Packages.xhtml2pdf
<pre>    page.merge_page(pagebg, over=False)
/nix/store/78c9ix01cr54ighhhhwiwq778qdvjn0m-python3.13-pypdf-7.0.0/lib/python3.13/site-packages/pypdf/_page.py:1240: in merge_page
    self._merge_page(page2, over=over, expand=expand)
/nix/store/78c9ix01cr54ighhhhwiwq778qdvjn0m-python3.13-pypdf-7.0.0/lib/python3.13/site-packages/pypdf/_page.py:1344: in _merge_page
    self.replace_contents(ContentStream(new_content_array, self.pdf))
/nix/store/78c9ix01cr54ighhhhwiwq778qdvjn0m-python3.13-pypdf-7.0.0/lib/python3.13/site-packages/pypdf/_page.py:1177: in replace_contents
    deprecation(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

msg = &#x27;Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated and has been removed in pypd...ge to the writer first or use `PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable.&#x27;

    def deprecation(msg: str) -&gt; NoReturn:
&gt;       raise DeprecationError(msg)
E       pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated and has been removed in pypdf 7.0.0. Attach the page to the writer first or use `PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable.

/nix/store/78c9ix01cr54ighhhhwiwq778qdvjn0m-python3.13-pypdf-7.0.0/lib/python3.13/site-packages/pypdf/_utils.py:470: DeprecationError
=========================== short test summary info ============================
FAILED tests/test_document.py::DocumentTest::test_document_background_image - pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for ...
FAILED tests/test_document.py::DocumentTest::test_document_background_image_not_on_all_pages - pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for ...
================= 2 failed, 168 passed, 2 deselected in 14.09s =================</pre>

python314Packages.opensfm
<pre>
    def test_shot_view_ref_count() -&gt; None:
        &quot;&quot;&quot;Test that accessing shots via shot views maintains the map alive.&quot;&quot;&quot;
        rec = types.Reconstruction()
        camera1 = pygeometry.Camera.create_spherical()
        camera1.id = &quot;camera1&quot;
        rec.add_camera(camera1)
        rec.create_shot(&quot;shot1&quot;, &quot;camera1&quot;, pygeometry.Pose())
        rec.create_shot(&quot;shot2&quot;, &quot;camera1&quot;, pygeometry.Pose())

        # The reconstruction has ref count = 2
        count = sys.getrefcount(rec)
&gt;       assert count == 2
E       assert 1 == 2

opensfm/test/test_types.py:293: AssertionError
=========================== short test summary info ============================
FAILED opensfm/test/test_commands.py::test_run_all - _pickle.UnpicklingError: global &#x27;numpy._core.numeric._frombuffer&#x27; is forbidden
FAILED opensfm/test/test_types.py::test_shot_view_ref_count - assert 1 == 2
=========== 2 failed, 250 passed, 1 deselected in 886.75s (0:14:46) ============</pre>

python314Packages.xhtml2pdf
<pre>    page.merge_page(pagebg, over=False)
/nix/store/qiy60say4kal5m9rrgkdfp46sbk3n009-python3.14-pypdf-7.0.0/lib/python3.14/site-packages/pypdf/_page.py:1240: in merge_page
    self._merge_page(page2, over=over, expand=expand)
/nix/store/qiy60say4kal5m9rrgkdfp46sbk3n009-python3.14-pypdf-7.0.0/lib/python3.14/site-packages/pypdf/_page.py:1344: in _merge_page
    self.replace_contents(ContentStream(new_content_array, self.pdf))
/nix/store/qiy60say4kal5m9rrgkdfp46sbk3n009-python3.14-pypdf-7.0.0/lib/python3.14/site-packages/pypdf/_page.py:1177: in replace_contents
    deprecation(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

msg = &#x27;Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated and has been removed in pypd...ge to the writer first or use `PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable.&#x27;

    def deprecation(msg: str) -&gt; NoReturn:
&gt;       raise DeprecationError(msg)
E       pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated and has been removed in pypdf 7.0.0. Attach the page to the writer first or use `PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable.

/nix/store/qiy60say4kal5m9rrgkdfp46sbk3n009-python3.14-pypdf-7.0.0/lib/python3.14/site-packages/pypdf/_utils.py:470: DeprecationError
=========================== short test summary info ============================
FAILED tests/test_document.py::DocumentTest::test_document_background_image - pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for ...
FAILED tests/test_document.py::DocumentTest::test_document_background_image_not_on_all_pages - pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for ...
================= 2 failed, 168 passed, 2 deselected in 13.43s =================</pre>

scantpaper
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.13.17-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.51%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_06093_dialog_scan.py::test_inexact - AssertionError: all callbacks ran
FAILED scantpaper/tests/test_141_save_image.py::test_save_image_with_ampersand - IndexError: list index out of range
FAILED scantpaper/tests/test_1622_import_multipage_pdf.py::test_import_multipage_pdf_with_not_enough_images - AssertionError: all callbacks run
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_threshold - TypeError: object of type &#x27;NoneType&#x27; has no len()
FAILED scantpaper/tests/test_211_tools.py::test_negate[pnm-L-255-255] - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_negate[png-RGBA-white1-255] - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_unsharp_mask - IndexError: list index out of range
FAILED scantpaper/tests/test_411_tesseract.py::test_tesseract_in_thread - AssertionError: Tesseract returned &quot;The&quot;
FAILED scantpaper/tests/test_51_process_chain.py::test_process_chain - AssertionError: display callback called for import, rotate, unpaper, tesseract
FAILED scantpaper/tests/test_51_process_chain.py::test_tesseract_in_process_chain - AssertionError: display callback called for import, rotate, tesseract
= 12 failed, 916 passed, 1 skipped, 5 xfailed, 65 warnings in 1230.16s (0:20:30) =</pre>
