From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: fix build
Date: Wed, 03 Sep 2025 10:33:19 +0000
Message-ID: <438551.c3248676469@nixpkgs.nixlore.dev>
In-Reply-To: <438551@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551#issuecomment-3248676469
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438551`
Commit: `3f2bd9b1e65d331d00d2a85fad101247549fa529`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-serve
- python312Packages.docling-serve.dist

  :white_check_mark: 20 packages built:

- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- open-webui
- open-webui.dist
- owocr
- owocr.dist
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling.dist
- python312Packages.rapidocr
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.rapidocr.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist

---

Error logs: `x86_64-linux`

docling-serve
<pre>adding &#x27;docling_serve/datamodel/responses.py&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/METADATA&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/WHEEL&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/entry_points.txt&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/top_level.txt&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built docling_serve-1.1.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_serve-1.1.0...OK
Repacking wheel as ./docling_serve-1.1.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.1.0-py3-none-any.whl
  - docling-mcp not installed</pre>
