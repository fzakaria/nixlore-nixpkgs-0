From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Wed, 22 Apr 2026 05:05:00 +0000
Message-ID: <506426.c4293627065@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426#issuecomment-4293627065
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506426`
Commit: `ca2ca3a5ca18382bbfa3fa035dc6307db5181433`

---
### `aarch64-darwin`

  :x: 18 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-jobkit.dist
- python314Packages.docling-mcp
- python314Packages.docling-mcp.dist
- python314Packages.docling-serve
- python314Packages.docling-serve.dist
- python314Packages.docling.dist

  :white_check_mark: 12 packages built:

- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.scalar-fastapi
- python313Packages.scalar-fastapi.dist
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist
- python314Packages.docling-parse
- python314Packages.docling-parse.dist
- python314Packages.scalar-fastapi
- python314Packages.scalar-fastapi.dist

---

Error logs: `aarch64-darwin`

docling
<pre>adding &#x27;docling/utils/visualization.py&#x27;
adding &#x27;docling-2.84.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling-2.84.0.dist-info/METADATA&#x27;
adding &#x27;docling-2.84.0.dist-info/WHEEL&#x27;
adding &#x27;docling-2.84.0.dist-info/entry_points.txt&#x27;
adding &#x27;docling-2.84.0.dist-info/top_level.txt&#x27;
adding &#x27;docling-2.84.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built docling-2.84.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-48830-3947664991/source/dist /nix/var/nix/builds/nix-48830-3947664991/source
Unpacking to: unpacked/docling-2.84.0...OK
Repacking wheel as ./docling-2.84.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-48830-3947664991/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling-2.84.0-py3-none-any.whl
  - ocrmac not installed</pre>

python314Packages.docling
<pre>adding &#x27;docling/utils/visualization.py&#x27;
adding &#x27;docling-2.84.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling-2.84.0.dist-info/METADATA&#x27;
adding &#x27;docling-2.84.0.dist-info/WHEEL&#x27;
adding &#x27;docling-2.84.0.dist-info/entry_points.txt&#x27;
adding &#x27;docling-2.84.0.dist-info/top_level.txt&#x27;
adding &#x27;docling-2.84.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built docling-2.84.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-48830-3947664990/source/dist /nix/var/nix/builds/nix-48830-3947664990/source
Unpacking to: unpacked/docling-2.84.0...OK
Repacking wheel as ./docling-2.84.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-48830-3947664990/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling-2.84.0-py3-none-any.whl
  - ocrmac not installed</pre>
