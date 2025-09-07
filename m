From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-core: 2.45.0 -> 2.48.1
Date: Sun, 07 Sep 2025 16:11:52 +0000
Message-ID: <440776.c3263879411@nixpkgs.nixlore.dev>
In-Reply-To: <440776@nixpkgs.nixlore.dev>
References: <440776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440776#issuecomment-3263879411
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440776`
Commit: `983fd120bfd47f740b52c1a46ef48f6bebb7ad83`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-serve
- python312Packages.docling-serve.dist

  :white_check_mark: 24 packages built:

- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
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
