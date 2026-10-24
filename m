From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport release-26.05] python3Packages.fpdf2: 2.8.5 -> 2.8.9
Date: Sat, 24 Oct 2026 03:42:24 +0000
Message-ID: <578038.c6379436104@nixpkgs.nixlore.dev>
In-Reply-To: <578038@nixpkgs.nixlore.dev>
References: <578038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578038#issuecomment-6379436104
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578038`
Commit: `1010a1131c4637b294b3a2f455c933192d35e5de`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml

  ❌ 2 packages failed to build:

- cewler
- python314Packages.opensfm

  ✅ 93 packages built:

- calibre-web
- mdbook-pdf-outline
- md2pdf
- ocrmypdf (python313Packages.ocrmypdf)
- pdfding
- pdfposter
- maigret
- diffoscopeMinimal
- python313Packages.comicon
- odoo18
- python313Packages.drafthorse
- comic-mandown
- python313Packages.html2pdf4doc
- python313Packages.camelot
- litellm
- python313Packages.mandown
- python313Packages.md2pdf
- python313Packages.fpdf2
- pretix
- python313Packages.ocrmypdf_16
- inventree
- python313Packages.pypdf
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.xhtml2pdf
- xml2rfc (python313Packages.xml2rfc)
- home-assistant-custom-components.waste_collection_schedule
- python313Packages.django-filingcabinet
- python313Packages.opensfm
- python314Packages.comicon
- python314Packages.drafthorse
- python314Packages.mandown
- python314Packages.html2pdf4doc
- froide
- python314Packages.camelot
- komikku
- python314Packages.md2pdf
- python314Packages.fpdf2
- python314Packages.pypdf
- python314Packages.ocrmypdf
- froide-govplan
- python314Packages.unstructured-client
- python313Packages.llama-index-readers-file
- render50
- paperless-ngx
- python314Packages.xhtml2pdf
- python313Packages.llama-index-readers-s3
- python314Packages.unstructured
- sasview
- scantpaper
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- python313Packages.otter-grader
- tests.replaceVars.replaceVarsWith.succeeds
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
- python314Packages.xml2rfc
- tests.testers.testEqualContents.unequalExe
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- python314Packages.ocrmypdf_16
- tests.dotnet.final-attrs.check-output
- xnlinkfinder
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-modifies-output
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.testers.testEqualContents.unequalExeInDir
- python314Packages.django-filingcabinet
- strictdoc
- diffoscope
- tocpdf
- newelle
- python314Packages.otter-grader
- typ2docx
- open-webui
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
================= 2 failed, 250 passed, 1 deselected in 41.90s =================</pre>
