From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.4.2 -> 6.6.0
Date: Wed, 14 Jan 2026 13:29:50 +0000
Message-ID: <473885.c3749575603@nixpkgs.nixlore.dev>
In-Reply-To: <473885@nixpkgs.nixlore.dev>
References: <473885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473885#issuecomment-3749575603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473885`
Commit: `ba007b6c8a39b6707281ce147b6d67407ef10bae`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- maigret
- maigret.dist
- python314Packages.xhtml2pdf
- python314Packages.xhtml2pdf.dist

  :white_check_mark: 112 packages built:

- calibre-web
- calibre-web.dist
- cewler
- cewler.dist
- comic-mandown
- comic-mandown.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- home-assistant-custom-components.waste_collection_schedule
- komikku
- mdbook-pdf-outline
- mdbook-pdf-outline.dist
- newelle
- open-webui
- open-webui.dist
- pretix
- pretix.dist
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.comicon
- python313Packages.comicon.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.drafthorse
- python313Packages.drafthorse.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.mandown
- python313Packages.mandown.dist
- python313Packages.pypdf
- python313Packages.pypdf.dist
- python313Packages.pypdf.doc
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- xml2rfc (python313Packages.xml2rfc)
- xml2rfc.dist (python313Packages.xml2rfc.dist)
- python314Packages.camelot
- python314Packages.camelot.dist
- python314Packages.comicon
- python314Packages.comicon.dist
- python314Packages.drafthorse
- python314Packages.drafthorse.dist
- python314Packages.fpdf2
- python314Packages.fpdf2.dist
- python314Packages.mandown
- python314Packages.mandown.dist
- python314Packages.pypdf
- python314Packages.pypdf.dist
- python314Packages.pypdf.doc
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-client.dist
- python314Packages.unstructured.dist
- python314Packages.xml2rfc
- python314Packages.xml2rfc.dist
- render50
- render50.dist
- sasview
- sasview.dist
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
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- tocpdf
- tocpdf.dist
- unstructured-api

---

Error logs: `x86_64-linux`

maigret
<pre>
tests/test_executors.py:39: AssertionError
------------------------------ Captured log setup ------------------------------
ERROR    root:conftest.py:60 Removed test reports []
----------------------------- Captured stdout call -----------------------------

Searching |████████████████                        | ▁▃▅ 4/10 [40%] in 0s (~0s,
Searching |████████████████                        | ▂▄▆ 4/10 [40%] in 0s (~0s,
Searching |████████████████                        | ▃▅▇ 4/10 [40%] in 0s (~0s,
Searching |████████████████                        | ▄▆█ 4/10 [40%] in 0s (~0s,
Searching |████████████████                        | ▅▇▇ 4/10 [40%] in 0s (~0s,
Searching |████████████████████████████            | ▆█▆ 7/10 [70%] in 0s (~0s,
Searching |████████████████████████████            | ▇▇▅ 7/10 [70%] in 0s (~0s,
Searching |████████████████████████████            | █▆▄ 7/10 [70%] in 0s (~0s,
Searching |████████████████████████████████████████| 10/10 [100%] in 0.2s (1517.
---------------------------- Captured log teardown -----------------------------
ERROR    root:conftest.py:60 Removed test reports []
=========================== short test summary info ============================
FAILED tests/test_executors.py::test_asyncio_progressbar_executor - assert 0.32674598693847656 &lt; 0.3
============ 1 failed, 61 passed, 1 skipped, 10 deselected in 5.31s ============</pre>
