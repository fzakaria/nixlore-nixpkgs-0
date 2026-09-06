From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.15.0 -> 6.16.2
Date: Sun, 06 Sep 2026 07:31:54 +0000
Message-ID: <559169.c5557755773@nixpkgs.nixlore.dev>
In-Reply-To: <559169@nixpkgs.nixlore.dev>
References: <559169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559169#issuecomment-5557755773
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559169`
Commit: `f072a8a65d901b6b2bbc71024680d39f6307a71b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 102 packages built:

- cai
- calibre-web
- cewler
- comic-mandown
- diffoscope
- diffoscopeMinimal
- froide
- froide-govplan
- home-assistant-custom-components.waste_collection_schedule
- inventree
- komikku
- litellm
- maigret
- md2pdf
- mdbook-pdf-outline
- newelle
- ocrmypdf
- odoo18
- open-webui
- paperless-ngx
- pdfalyzer
- pdfding
- pdfposter
- pretix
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
- python313Packages.ocrmypdf
- python313Packages.opensfm
- python313Packages.otter-grader
- python313Packages.pypdf
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.xhtml2pdf
- python313Packages.xml2rfc
- python314Packages.camelot
- python314Packages.comicon
- python314Packages.django-filingcabinet
- python314Packages.drafthorse
- python314Packages.fpdf2
- python314Packages.html2pdf4doc
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.mandown
- python314Packages.md2pdf
- python314Packages.ocrmypdf
- python314Packages.opensfm
- python314Packages.otter-grader
- python314Packages.pypdf
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.xhtml2pdf
- python314Packages.xml2rfc
- render50
- scantpaper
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

sasview
<pre>  File &quot;/nix/store/0f1q2jjdccwmijwr1g1wa7dmyljxnr4b-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/build.py&quot;, line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=[&quot;standard&quot;])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/0f1q2jjdccwmijwr1g1wa7dmyljxnr4b-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/plugin/interface.py&quot;, line 157, in build
    artifact = version_api[version](directory, **build_data)
  File &quot;/nix/store/0f1q2jjdccwmijwr1g1wa7dmyljxnr4b-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 529, in build_standard
    record = archive.add_file(included_file)
  File &quot;/nix/store/0f1q2jjdccwmijwr1g1wa7dmyljxnr4b-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 135, in add_file
    with open(included_file.path, &quot;rb&quot;) as in_file, self.zf.open(zip_info, &quot;w&quot;) as out_file:
                                                    ~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/0f1q2jjdccwmijwr1g1wa7dmyljxnr4b-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 82, in open
    raise ValueError(message)
ValueError: A second file is being added to the wheel archive at the same path: `sas/example_data/README.txt`.

The most likely cause of this is an entry in the `tool.hatch.build.targets.wheel.force-include` table. See: https://hatch.pypa.io/1.8/config/build/#forced-inclusion

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
