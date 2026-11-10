From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 7.0.0 -> 7.0.1
Date: Tue, 10 Nov 2026 22:30:24 +0000
Message-ID: <586305.c6781058125@nixpkgs.nixlore.dev>
In-Reply-To: <586305@nixpkgs.nixlore.dev>
References: <586305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586305#issuecomment-6781058125
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586305`
Commit: `920bdec4a1631fef705e8d8e5b1904a0484184d8`

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- froide
- froide-govplan
- inventree
- maigret
- ocrmypdf
- pdfalyzer
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.llama-index-readers-docling
- python313Packages.xhtml2pdf
- python314Packages.xhtml2pdf
- rayforge
- sasview
- scantpaper
- strictdoc
- typ2docx

  :white_check_mark: 116 packages built:

- cai
- calibre-web
- cewler
- comic-mandown
- diffoscope
- diffoscopeMinimal
- docling
- docling-serve
- home-assistant-custom-components.waste_collection_schedule
- komikku
- litellm
- md2pdf
- mdbook-pdf-outline
- newelle
- odoo18
- open-terminal
- open-webui
- paperless-ngx
- parsedmarc
- pdfding
- pdfposter
- pretix
- python313Packages.camelot
- python313Packages.comicon
- python313Packages.django-filingcabinet
- python313Packages.drafthorse
- python313Packages.extract-msg
- python313Packages.fpdf2
- python313Packages.html2pdf4doc
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.mail-parser
- python313Packages.mailsuite
- python313Packages.mandown
- python313Packages.md2pdf
- python313Packages.ocrmypdf
- python313Packages.opensfm
- python313Packages.otter-grader
- python313Packages.parsedmarc
- python313Packages.pymisp
- python313Packages.pypdf
- python313Packages.ratarmount
- python313Packages.ratarmountcore
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.xml2rfc
- python314Packages.camelot
- python314Packages.comicon
- python314Packages.django-filingcabinet
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.drafthorse
- python314Packages.extract-msg
- python314Packages.fpdf2
- python314Packages.html2pdf4doc
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.mail-parser
- python314Packages.mailsuite
- python314Packages.mandown
- python314Packages.md2pdf
- python314Packages.ocrmypdf
- python314Packages.opensfm
- python314Packages.otter-grader
- python314Packages.parsedmarc
- python314Packages.pymisp
- python314Packages.pypdf
- python314Packages.ratarmount
- python314Packages.ratarmountcore
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.xml2rfc
- ratarmount
- render50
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
- unstructured-api
- xml2rfc
- xnlinkfinder
- xsser

---

Error logs: `x86_64-linux`

inventree
<pre>    raise exc_value
  File &quot;/nix/store/c65kinrldwjpw0c8mwkhxgkkkyinxzgk-python3.14-django-5.2.19/lib/python3.14/site-packages/django/core/handlers/exception.py&quot;, line 55, in inner
    response = get_response(request)
  File &quot;/nix/store/c65kinrldwjpw0c8mwkhxgkkkyinxzgk-python3.14-django-5.2.19/lib/python3.14/site-packages/django/core/handlers/base.py&quot;, line 185, in _get_response
    response = middleware_method(
        request, callback, callback_args, callback_kwargs
    )
  File &quot;/build/source/src/backend/InvenTree/InvenTree/middleware.py&quot;, line 267, in process_view
    if self.is_multifactor_logged_in(request):
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/build/source/src/backend/InvenTree/InvenTree/middleware.py&quot;, line 249, in is_multifactor_logged_in
    did_use_passwordless_login(request)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
TypeError: did_use_passwordless_login() missing 1 required positional argument: &#x27;user&#x27;

----------------------------------------------------------------------
Ran 44 tests in 81.560s

FAILED (errors=1)
Destroying test database for alias &#x27;default&#x27;...</pre>

ocrmypdf
<pre>
        The imports are written out explicitly, rather than discovered by scanning
        the package, so that freezing tools such as PyInstaller can find them and
        so that a missing plugin is an ImportError rather than a silent omission.
        &quot;&quot;&quot;
&gt;       from ocrmypdf.builtin_plugins import (
            concurrency,
            default_filters,
            ghostscript,
            null_ocr,
            optimize,
            pypdfium,
            tesseract_ocr,
        )
E       ImportError: cannot import name &#x27;default_filters&#x27; from &#x27;ocrmypdf.builtin_plugins&#x27; (/nix/store/3f90xslmrwwgyv0rsgf69bj7lwwj41xb-python3.14-ocrmypdf-17.13.0/lib/python3.14/site-packages/ocrmypdf/builtin_plugins/__init__.py)

/nix/store/3f90xslmrwwgyv0rsgf69bj7lwwj41xb-python3.14-ocrmypdf-17.13.0/lib/python3.14/site-packages/ocrmypdf/_plugin_manager.py:56: ImportError
=========================== short test summary info ============================
FAILED tests/test_plugin_manager.py::test_builtins_registered_without_package_discovery - ImportError: cannot import name &#x27;default_filters&#x27; from &#x27;ocrmypdf.builtin_plugins&#x27; (/nix/store/3f90xslmrwwgyv0rsgf69bj7lwwj41xb-python3.14-ocrmypdf-17.13.0/lib/python3.14/site-packages/ocrmypdf/builtin_plugins/__init__.py)
====== 1 failed, 1956 passed, 235 skipped, 3 xfailed in 77.84s (0:01:17) =======</pre>

pdfalyzer
<pre>  File &quot;/nix/store/n64gmpp139gjvmvn6zl3qhqbrjahjldm-pdfalyzer-1.19.6/lib/python3.14/site-packages/pdfalyzer/config.py&quot;, line 18, in &lt;module&gt;
    from pdfalyzer.output.theme import COMPLETE_THEME_DICT
  File &quot;/nix/store/n64gmpp139gjvmvn6zl3qhqbrjahjldm-pdfalyzer-1.19.6/lib/python3.14/site-packages/pdfalyzer/output/theme.py&quot;, line 23, in &lt;module&gt;
    from pdfalyzer.util import adobe_strings
  File &quot;/nix/store/n64gmpp139gjvmvn6zl3qhqbrjahjldm-pdfalyzer-1.19.6/lib/python3.14/site-packages/pdfalyzer/util/adobe_strings.py&quot;, line 15, in &lt;module&gt;
    AA                   = CatalogDictionary.AA  # Automatic Action
                           ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ixn87il9313b1kgx5vhjm628s76f490p-python3.14-pypdf-7.0.1/lib/python3.14/site-packages/pypdf/constants.py&quot;, line 650, in __getattribute__
    deprecation_with_replacement(&quot;CatalogDictionary&quot;, &quot;CatalogAttributes&quot;, &quot;7.0.0&quot;)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ixn87il9313b1kgx5vhjm628s76f490p-python3.14-pypdf-7.0.1/lib/python3.14/site-packages/pypdf/_utils.py&quot;, line 483, in deprecation_with_replacement
    deprecation(
    ~~~~~~~~~~~^
        f&quot;{old_name} is deprecated and was removed in pypdf {removed_in}. Use {new_name} instead.&quot;
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/ixn87il9313b1kgx5vhjm628s76f490p-python3.14-pypdf-7.0.1/lib/python3.14/site-packages/pypdf/_utils.py&quot;, line 470, in deprecation
    raise DeprecationError(msg)
pypdf.errors.DeprecationError: CatalogDictionary is deprecated and was removed in pypdf 7.0.0. Use CatalogAttributes instead.</pre>

python313Packages.docling-slim
<pre>
tests/test_picture_description_rgb_conversion.py::test_picture_classifier_flattens_transparency_onto_white[rgba]
tests/test_picture_description_rgb_conversion.py::test_picture_classifier_flattens_transparency_onto_white[palette_trns]
  /build/source/docling/models/stages/picture_classifier/document_picture_classifier.py:195: DeprecationWarning: Field `annotations` is deprecated; use `meta` instead.
    item.annotations.append(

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
==== 1 failed, 4072 passed, 75 skipped, 9394 warnings in 634.08s (0:10:34) =====</pre>

python313Packages.xhtml2pdf
<pre>    page.merge_page(pagebg, over=False)
/nix/store/y0jf4j69z3kqyr2rnwxbmmbb51hww4pf-python3.13-pypdf-7.0.1/lib/python3.13/site-packages/pypdf/_page.py:1256: in merge_page
    self._merge_page(page2, over=over, expand=expand)
/nix/store/y0jf4j69z3kqyr2rnwxbmmbb51hww4pf-python3.13-pypdf-7.0.1/lib/python3.13/site-packages/pypdf/_page.py:1360: in _merge_page
    self.replace_contents(ContentStream(new_content_array, self.pdf))
/nix/store/y0jf4j69z3kqyr2rnwxbmmbb51hww4pf-python3.13-pypdf-7.0.1/lib/python3.13/site-packages/pypdf/_page.py:1193: in replace_contents
    deprecation(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

msg = &#x27;Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated and has been removed in pypd...ge to the writer first or use `PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable.&#x27;

    def deprecation(msg: str) -&gt; NoReturn:
&gt;       raise DeprecationError(msg)
E       pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated and has been removed in pypdf 7.0.0. Attach the page to the writer first or use `PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable.

/nix/store/y0jf4j69z3kqyr2rnwxbmmbb51hww4pf-python3.13-pypdf-7.0.1/lib/python3.13/site-packages/pypdf/_utils.py:470: DeprecationError
=========================== short test summary info ============================
FAILED tests/test_document.py::DocumentTest::test_document_background_image - pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for ...
FAILED tests/test_document.py::DocumentTest::test_document_background_image_not_on_all_pages - pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for ...
================= 2 failed, 168 passed, 2 deselected in 17.40s =================</pre>

python314Packages.xhtml2pdf
<pre>    page.merge_page(pagebg, over=False)
/nix/store/ixn87il9313b1kgx5vhjm628s76f490p-python3.14-pypdf-7.0.1/lib/python3.14/site-packages/pypdf/_page.py:1256: in merge_page
    self._merge_page(page2, over=over, expand=expand)
/nix/store/ixn87il9313b1kgx5vhjm628s76f490p-python3.14-pypdf-7.0.1/lib/python3.14/site-packages/pypdf/_page.py:1360: in _merge_page
    self.replace_contents(ContentStream(new_content_array, self.pdf))
/nix/store/ixn87il9313b1kgx5vhjm628s76f490p-python3.14-pypdf-7.0.1/lib/python3.14/site-packages/pypdf/_page.py:1193: in replace_contents
    deprecation(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

msg = &#x27;Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated and has been removed in pypd...ge to the writer first or use `PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable.&#x27;

    def deprecation(msg: str) -&gt; NoReturn:
&gt;       raise DeprecationError(msg)
E       pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for pages not assigned to a writer is deprecated and has been removed in pypdf 7.0.0. Attach the page to the writer first or use `PdfWriter(clone_from=...)` directly. The existing approach has proved being unreliable.

/nix/store/ixn87il9313b1kgx5vhjm628s76f490p-python3.14-pypdf-7.0.1/lib/python3.14/site-packages/pypdf/_utils.py:470: DeprecationError
=========================== short test summary info ============================
FAILED tests/test_document.py::DocumentTest::test_document_background_image - pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for ...
FAILED tests/test_document.py::DocumentTest::test_document_background_image_not_on_all_pages - pypdf.errors.DeprecationError: Calling `PageObject.replace_contents()` for ...
================= 2 failed, 168 passed, 2 deselected in 3.48s ==================</pre>

scantpaper
<pre>
scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.10-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.94%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 852 warnings in 372.61s (0:06:12) =</pre>

typ2docx
<pre>    Finished `release` profile [optimized] target(s) in 18m 04s
📦 Including files matching &quot;convert.py&quot;
📦 Including files matching &quot;export.js&quot;
📦 Including files matching &quot;main.py&quot;
📦 Including files matching &quot;merge.ps1&quot;
📦 Including files matching &quot;merge.sh&quot;
📦 Including files matching &quot;merge.xslt&quot;
📦 Including files matching &quot;pdfservices.py&quot;
📦 Including files matching &quot;preamble.typ&quot;
📦 Including files matching &quot;saxon.py&quot;
📦 Including files matching &quot;typ2docx.js&quot;
📦 Including files matching &quot;utils.py&quot;
📦 Built wheel for CPython 3.14 to /build/source/dist/typ2docx-0.8.0-cp314-cp314-linux_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 18 minutes 22 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for typ2docx-0.8.0-cp314-cp314-linux_x86_64.whl
  - click not installed</pre>
