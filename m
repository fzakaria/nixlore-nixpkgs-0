From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymupdf: fix cross-compilation
Date: Thu, 12 Nov 2026 17:05:25 +0000
Message-ID: <587217.c6830368915@nixpkgs.nixlore.dev>
In-Reply-To: <587217@nixpkgs.nixlore.dev>
References: <587217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587217#issuecomment-6830368915
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587217`
Commit: `c337310dc9662793cb821efc6ada37b3ae128980`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 5 packages failed to build:

- pdfalyzer
- typ2docx
- python313Packages.svgdigitizer
- python314Packages.svgdigitizer
- rayforge

  ✅ 31 packages built:

- cardimpose
- mcomix
- python313Packages.cardimpose
- censor
- python313Packages.llama-index-readers-file
- lue
- python313Packages.pymupdf
- python313Packages.llm-pdf-to-images
- python313Packages.pymupdf4llm
- plakativ
- python313Packages.llama-index-readers-s3
- python314Packages.cardimpose
- browsr
- python313Packages.pytikz-allefeld
- libretranslate
- python313Packages.argos-translate-files
- kcc
- python314Packages.pymupdf
- python313Packages.pdf2docx
- python314Packages.pymupdf4llm
- python314Packages.llm-pdf-to-images
- pdf-mcp
- python314Packages.pdf2docx
- python314Packages.argos-translate-files
- python314Packages.pytikz-allefeld
- python314Packages.llama-index-readers-file
- termpdfpy
- python314Packages.libretranslate
- python313Packages.libretranslate
- python314Packages.llama-index-readers-s3
- newelle

---

Error logs: `x86_64-linux`

pdfalyzer
<pre>  File &quot;/nix/store/1fp1vdyyxyz3q3c0lrp6iy3g6yhjfzny-pdfalyzer-1.19.6/lib/python3.14/site-packages/pdfalyzer/config.py&quot;, line 18, in &lt;module&gt;
    from pdfalyzer.output.theme import COMPLETE_THEME_DICT
  File &quot;/nix/store/1fp1vdyyxyz3q3c0lrp6iy3g6yhjfzny-pdfalyzer-1.19.6/lib/python3.14/site-packages/pdfalyzer/output/theme.py&quot;, line 23, in &lt;module&gt;
    from pdfalyzer.util import adobe_strings
  File &quot;/nix/store/1fp1vdyyxyz3q3c0lrp6iy3g6yhjfzny-pdfalyzer-1.19.6/lib/python3.14/site-packages/pdfalyzer/util/adobe_strings.py&quot;, line 15, in &lt;module&gt;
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

typ2docx
<pre>    Finished `release` profile [optimized] target(s) in 1m 02s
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
buildPhase completed in 1 minutes 3 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for typ2docx-0.8.0-cp314-cp314-linux_x86_64.whl
  - click not installed</pre>

python313Packages.svgdigitizer
<pre>adding &#x27;svgdigitizer/test/cli.py&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/METADATA&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/WHEEL&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/entry_points.txt&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/top_level.txt&#x27;
adding &#x27;svgdigitizer-0.14.5.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built svgdigitizer-0.14.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/svgdigitizer-0.14.5...OK
Repacking wheel as ./svgdigitizer-0.14.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for svgdigitizer-0.14.5-py3-none-any.whl
  - pillow&lt;13,&gt;=9 not satisfied by version 13.0.0</pre>
