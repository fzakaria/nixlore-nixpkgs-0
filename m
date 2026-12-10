From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 7.2.0 -> 7.3.1
Date: Thu, 10 Dec 2026 09:44:28 +0000
Message-ID: <599485.c7581842333@nixpkgs.nixlore.dev>
In-Reply-To: <599485@nixpkgs.nixlore.dev>
References: <599485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599485#issuecomment-7581842333
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599485`
Commit: `648c2be9b2e574147e6073adde14d57006f27f03`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- froide
- ocrmypdf
- rayforge
- scantpaper

  :white_check_mark: 130 packages built:

- cai
- cewler
- comic-mandown
- diffoscope
- diffoscopeMinimal
- docling
- docling-serve
- froide-govplan
- home-assistant-custom-components.waste_collection_schedule
- inventree
- komikku
- litellm
- maigret
- md2pdf
- mdbook-pdf-outline
- mealie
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
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.drafthorse
- python313Packages.extract-msg
- python313Packages.fpdf2
- python313Packages.html2pdf4doc
- python313Packages.llama-index-readers-docling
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
- python313Packages.xhtml2pdf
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
- python314Packages.xhtml2pdf
- python314Packages.xml2rfc
- ratarmount
- render50
- sasview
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
- xml2rfc
- xnlinkfinder
- xsser

---

Error logs: `x86_64-linux`

froide
<pre>ERROR froide/account/tests/test_mfa.py::test_go_with_mfa_login_optional - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_request.py::test_public_body_new_user_request - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_api_request.py::OAuthApiTest::test_filter_other_private_requests - django.db.utils.OperationalError: out of shared memory
ERROR froide/publicbody/tests/test_web.py::PublicBodyTest::test_csv_command - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_auth.py::test_read_foirequest_queryset_user - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_mail.py::test_attachment_name_redaction - django.db.utils.OperationalError: out of shared memory
ERROR froide/accesstoken/tests.py::test_get_token_by_user - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequestfollower/tests.py::FoiRequestFollowerTest::test_updates - django.db.utils.OperationalError: out of shared memory
=========== 79 passed, 457 warnings, 252 errors in 328.46s (0:05:28) ===========
stopping postgresql
waiting for server to shut down....2026-12-10 09:14:36.290 UTC [4866] LOG:  received fast shutdown request
2026-12-10 09:14:36.366 UTC [4866] LOG:  aborting any active transactions
2026-12-10 09:14:36.369 UTC [4866] LOG:  background worker &quot;logical replication launcher&quot; (PID 4875) exited with exit code 1
.......2026-12-10 09:14:43.683 UTC [4870] LOG:  checkpoint complete: wrote 5434 buffers (33.2%), wrote 2 SLRU buffers; 0 WAL file(s) added, 0 removed, 39 recycled; write=97.964 s, sync=2.202 s, total=105.289 s; sync files=38511, longest=0.006 s, average=0.001 s; distance=643127 kB, estimate=643127 kB; lsn=0/60986180, redo lsn=0/4983A780
2026-12-10 09:14:43.688 UTC [4870] LOG:  shutting down
2026-12-10 09:14:43.690 UTC [4870] LOG:  checkpoint starting: shutdown immediate
2026-12-10 09:14:44.175 UTC [4870] LOG:  checkpoint complete: wrote 6524 buffers (39.8%), wrote 4 SLRU buffers; 0 WAL file(s) added, 0 removed, 23 recycled; write=0.167 s, sync=0.172 s, total=0.487 s; sync files=1970, longest=0.053 s, average=0.001 s; distance=378158 kB, estimate=616630 kB; lsn=0/609861F8, redo lsn=0/609861F8
2026-12-10 09:14:44.278 UTC [4866] LOG:  database system is shut down
 done
server stopped</pre>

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
E       ImportError: cannot import name &#x27;default_filters&#x27; from &#x27;ocrmypdf.builtin_plugins&#x27; (/nix/store/1r0zx9b721lyhiphma7smbmhgggm05wf-python3.14-ocrmypdf-17.13.0/lib/python3.14/site-packages/ocrmypdf/builtin_plugins/__init__.py)

/nix/store/1r0zx9b721lyhiphma7smbmhgggm05wf-python3.14-ocrmypdf-17.13.0/lib/python3.14/site-packages/ocrmypdf/_plugin_manager.py:56: ImportError
=========================== short test summary info ============================
FAILED tests/test_plugin_manager.py::test_builtins_registered_without_package_discovery - ImportError: cannot import name &#x27;default_filters&#x27; from &#x27;ocrmypdf.builtin_plugins&#x27; (/nix/store/1r0zx9b721lyhiphma7smbmhgggm05wf-python3.14-ocrmypdf-17.13.0/lib/python3.14/site-packages/ocrmypdf/builtin_plugins/__init__.py)
====== 1 failed, 1956 passed, 235 skipped, 3 xfailed in 76.20s (0:01:16) =======</pre>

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
========== 2 failed, 6699 passed, 877 deselected in 412.84s (0:06:52) ==========</pre>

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
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 846 warnings in 365.05s (0:06:05) =</pre>
