From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymupdf: fix cross-compilation
Date: Thu, 12 Nov 2026 17:08:58 +0000
Message-ID: <587217.c6830455594@nixpkgs.nixlore.dev>
In-Reply-To: <587217@nixpkgs.nixlore.dev>
References: <587217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587217#issuecomment-6830455594
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587217 --checkout commit`
Commit: `c337310dc9662793cb821efc6ada37b3ae128980`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 3 packages failed to build:

- python313Packages.svgdigitizer
- python314Packages.svgdigitizer
- typ2docx

  ✅ 29 packages built:

- cardimpose
- lue
- mcomix
- browsr
- plakativ
- censor
- libretranslate
- python313Packages.cardimpose
- pdf-mcp
- python313Packages.argos-translate-files
- python313Packages.libretranslate
- python313Packages.pdf2docx
- python313Packages.pymupdf
- python313Packages.pymupdf4llm
- python313Packages.pytikz-allefeld
- python314Packages.argos-translate-files
- python313Packages.llm-pdf-to-images
- python313Packages.llama-index-readers-file
- python314Packages.cardimpose
- python313Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-s3
- python314Packages.pdf2docx
- python314Packages.pymupdf
- python314Packages.llama-index-readers-file
- python314Packages.libretranslate
- python314Packages.pymupdf4llm
- python314Packages.llm-pdf-to-images
- termpdfpy
- python314Packages.pytikz-allefeld

---

Error logs: `aarch64-darwin`

python313Packages.svgdigitizer
<pre>adding &#x27;svgdigitizer/test/cli.py&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/METADATA&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/WHEEL&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/entry_points.txt&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/top_level.txt&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built svgdigitizer-0.14.5-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-69230-3813883566/source/dist /nix/var/nix/builds/nix-69230-3813883566/source
Unpacking to: unpacked/svgdigitizer-0.14.5...OK
Repacking wheel as ./svgdigitizer-0.14.5-py3-none-any.whl...OK
/nix/var/nix/builds/nix-69230-3813883566/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for svgdigitizer-0.14.5-py3-none-any.whl
  - pillow&lt;13,&gt;=9 not satisfied by version 13.0.0</pre>

python314Packages.svgdigitizer
<pre>adding &#x27;svgdigitizer/test/cli.py&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/METADATA&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/WHEEL&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/entry_points.txt&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/top_level.txt&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built svgdigitizer-0.14.5-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-69230-3813883588/source/dist /nix/var/nix/builds/nix-69230-3813883588/source
Unpacking to: unpacked/svgdigitizer-0.14.5...OK
Repacking wheel as ./svgdigitizer-0.14.5-py3-none-any.whl...OK
/nix/var/nix/builds/nix-69230-3813883588/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for svgdigitizer-0.14.5-py3-none-any.whl
  - pillow&lt;13,&gt;=9 not satisfied by version 13.0.0</pre>

typ2docx
<pre>⚠️  Warning: Your library requires copying the above external libraries. Re-run with `--auditwheel=repair` to copy them into the wheel.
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
📦 Built wheel for CPython 3.14 to /nix/var/nix/builds/nix-69230-3813883601/source/dist/typ2docx-0.8.0-cp314-cp314-macosx_14_0_arm64.whl
Finished maturinBuildHook
buildPhase completed in 51 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for typ2docx-0.8.0-cp314-cp314-macosx_14_0_arm64.whl
  - click not installed</pre>
