From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Fri, 03 Apr 2026 23:36:57 +0000
Message-ID: <506426.c4185621429@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426#issuecomment-4185621429
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506426`
Commit: `bbf09a9648fb2b6ca5a60e120ca23b7b73a61809`

---
### `x86_64-linux`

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

  :white_check_mark: 8 packages built:

- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist
- python314Packages.docling-parse
- python314Packages.docling-parse.dist

---

Error logs: `x86_64-linux`

docling
<pre>adding &#x27;docling-2.69.1.dist-info/WHEEL&#x27;
adding &#x27;docling-2.69.1.dist-info/entry_points.txt&#x27;
adding &#x27;docling-2.69.1.dist-info/top_level.txt&#x27;
adding &#x27;docling-2.69.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built docling-2.69.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling-2.69.1...OK
Repacking wheel as ./docling-2.69.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling-2.69.1-py3-none-any.whl
  - docling-parse&lt;5.0.0,&gt;=4.7.0 not satisfied by version 5.7.0
  - huggingface-hub&lt;1,&gt;=0.23 not satisfied by version 1.5.0
  - typer&lt;0.20.0,&gt;=0.12.5 not satisfied by version 0.24.0
  - polyfactory not installed</pre>
