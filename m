From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.latex2mathml: 3.78.0 -> 3.78.1
Date: Tue, 02 Sep 2025 13:22:56 +0000
Message-ID: <439394.c3245334335@nixpkgs.nixlore.dev>
In-Reply-To: <439394@nixpkgs.nixlore.dev>
References: <439394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439394#issuecomment-3245334335
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439394`
Commit: `51a8eef0ecd0749c165232c9eacf11b5ad158be8`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-serve
- python312Packages.docling-serve.dist

  :white_check_mark: 36 packages built:

- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- latex2mathml (python313Packages.latex2mathml)
- latex2mathml.dist (python313Packages.latex2mathml.dist)
- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling.dist
- python312Packages.latex2mathml
- python312Packages.latex2mathml.dist
- python312Packages.schemdraw
- python312Packages.schemdraw.dist
- python312Packages.ziamath
- python312Packages.ziamath.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.schemdraw
- python313Packages.schemdraw.dist
- python313Packages.ziamath
- python313Packages.ziamath.dist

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
