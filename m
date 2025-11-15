From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pymupdf: 1.26.4 -> 1.26.6
Date: Sat, 15 Nov 2025 14:31:09 +0000
Message-ID: <461885.c3536540665@nixpkgs.nixlore.dev>
In-Reply-To: <461885@nixpkgs.nixlore.dev>
References: <461885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461885#issuecomment-3536540665
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, round 2! This time with 1.26.6. 🚀

Fails to build on darwin due to pyarrow (#461396) (like before), and the `*-linux` build failures are unrelated to this PR from what I can see.

## `nixpkgs-review` result for [#461885](https://github.com/NixOS/nixpkgs/pull/461885)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461885`
Commit: [`267abe0d1ed360f505f7e614f6cd79ad9d886e76`](https://github.com/NixOS/nixpkgs/commit/267abe0d1ed360f505f7e614f6cd79ad9d886e76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/267abe0d1ed360f505f7e614f6cd79ad9d886e76..pull/461885/head))
Merge: [`92460d8faf4ba4779e1ec55289458566f25a7c6b`](https://github.com/NixOS/nixpkgs/commit/92460d8faf4ba4779e1ec55289458566f25a7c6b)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/19391015668

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.llama-index
- python312Packages.llama-index.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.llama-index
- python313Packages.llama-index.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist

  :white_check_mark: 57 packages built:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- kcc
- kcc.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- lue
- lue.dist
- mcomix
- mcomix.dist
- newelle
- plakativ
- plakativ.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- termpdfpy
- termpdfpy.dist

---

Error logs: `x86_64-linux`

python312Packages.svgdigitizer
<pre>adding &#x27;svgdigitizer/svgplot.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/__init__.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/cv.py&#x27;
adding &#x27;svgdigitizer/test/__init__.py&#x27;
adding &#x27;svgdigitizer/test/cli.py&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/METADATA&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/WHEEL&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/entry_points.txt&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/top_level.txt&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built svgdigitizer-0.13.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for svgdigitizer-0.13.0-py3-none-any.whl
  - pillow&lt;12,&gt;=9 not satisfied by version 12.0.0</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.llama-index
- python312Packages.llama-index.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.llama-index
- python313Packages.llama-index.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist

  :white_check_mark: 53 packages built:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- kcc
- kcc.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- lue
- lue.dist
- mcomix
- mcomix.dist
- newelle
- plakativ
- plakativ.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- termpdfpy
- termpdfpy.dist

---

Error logs: `aarch64-linux`

python312Packages.svgdigitizer
<pre>adding &#x27;svgdigitizer/svgplot.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/__init__.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/cv.py&#x27;
adding &#x27;svgdigitizer/test/__init__.py&#x27;
adding &#x27;svgdigitizer/test/cli.py&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/METADATA&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/WHEEL&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/entry_points.txt&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/top_level.txt&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built svgdigitizer-0.13.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for svgdigitizer-0.13.0-py3-none-any.whl
  - pillow&lt;12,&gt;=9 not satisfied by version 12.0.0</pre>
