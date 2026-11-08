From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [26.05] python3Packages.pypdf: 6.15.0 -> 6.21.4
Date: Sun, 08 Nov 2026 21:20:35 +0000
Message-ID: <582473.r5819714616@nixpkgs.nixlore.dev>
In-Reply-To: <582473@nixpkgs.nixlore.dev>
References: <582473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582473#pullrequestreview-5819714616
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582473`
Commit: `d6f28f7253592f8eec7fcee34b6e6dd11d787a3a`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml

  ❌ 3 packages failed to build:

- cewler
- python314Packages.opensfm
- scantpaper

  ✅ 92 packages built:

- calibre-web
- comic-mandown
- diffoscopeMinimal
- home-assistant-custom-components.waste_collection_schedule
- komikku
- froide
- froide-govplan
- md2pdf
- mdbook-pdf-outline
- inventree
- maigret
- ocrmypdf (python313Packages.ocrmypdf)
- litellm
- odoo18
- pdfding
- pdfposter
- paperless-ngx
- python313Packages.camelot
- python313Packages.comicon
- python313Packages.django-filingcabinet
- python313Packages.drafthorse
- python313Packages.fpdf2
- python313Packages.html2pdf4doc
- pretix
- python313Packages.llama-index-readers-file
- python313Packages.mandown
- newelle
- python313Packages.ocrmypdf_16
- python313Packages.md2pdf
- python313Packages.llama-index-readers-s3
- python313Packages.pypdf
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.xhtml2pdf
- python313Packages.opensfm
- xml2rfc (python313Packages.xml2rfc)
- diffoscope
- python314Packages.camelot
- python314Packages.drafthorse
- python314Packages.fpdf2
- python314Packages.html2pdf4doc
- python314Packages.mandown
- python314Packages.md2pdf
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16
- python314Packages.comicon
- python313Packages.otter-grader
- python314Packages.pypdf
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.xml2rfc
- render50
- python314Packages.xhtml2pdf
- sasview
- strictdoc
- open-webui
- python314Packages.otter-grader
- tests.dotnet.final-attrs.override-has-no-effect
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
- python314Packages.django-filingcabinet
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-modifies-output
- tests.testers.testEqualContents.nonExistentPath
- xnlinkfinder
- tests.dotnet.final-attrs.output-matches-const
- tocpdf
- typ2docx
- unstructured-api

---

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
================= 2 failed, 250 passed, 1 deselected in 58.70s =================</pre>

scantpaper
<pre>
scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:500: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.13.17-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.83%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 2 failed, 926 passed, 1 skipped, 5 xfailed, 64 warnings in 274.21s (0:04:34) =</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
