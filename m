From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.15.0 -> 6.16.2
Date: Thu, 03 Sep 2026 07:05:13 +0000
Message-ID: <559169.c5521915493@nixpkgs.nixlore.dev>
In-Reply-To: <559169@nixpkgs.nixlore.dev>
References: <559169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559169#issuecomment-5521915493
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

  :x: 4 packages failed to build:

- diffoscope
- python313Packages.xml2rfc
- python314Packages.xml2rfc
- sasview

  :white_check_mark: 99 packages built:

- cai
- calibre-web
- cewler
- comic-mandown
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

Error logs: `x86_64-linux`

python313Packages.xml2rfc
<pre>checking for references to /build/ in /nix/store/v5m9h3hsqgjpviqqizs87qn4cgnc3mwg-python3.13-xml2rfc-3.33.0-dist...
patching script interpreter paths in /nix/store/v5m9h3hsqgjpviqqizs87qn4cgnc3mwg-python3.13-xml2rfc-3.33.0-dist
Rewriting #!/nix/store/7jydrdpxlsqjdlrxxxy15i5vw4bad4rs-python3-3.13.15/bin/python3.13 to #!/nix/store/7jydrdpxlsqjdlrxxxy15i5vw4bad4rs-python3-3.13.15
wrapping `/nix/store/4n4zpkms1q17h6pmpanbcikvy7lxrrlr-python3.13-xml2rfc-3.33.0/bin/xml2rfc&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: xml2rfc
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;xml2rfc&#x27; derivation has version &#x27;3.33.0&#x27; but .dist-info/METADATA specifies version &#x27;3.32.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.xml2rfc
<pre>checking for references to /build/ in /nix/store/vv0igqlz3dipk31xpgmzkjqqn3n0gsdy-python3.14-xml2rfc-3.33.0-dist...
patching script interpreter paths in /nix/store/vv0igqlz3dipk31xpgmzkjqqn3n0gsdy-python3.14-xml2rfc-3.33.0-dist
Rewriting #!/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14 to #!/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7
wrapping `/nix/store/84lhk00fjjzpizlgp1awmph3nka6hkzf-python3.14-xml2rfc-3.33.0/bin/xml2rfc&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: xml2rfc
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;xml2rfc&#x27; derivation has version &#x27;3.33.0&#x27; but .dist-info/METADATA specifies version &#x27;3.32.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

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
