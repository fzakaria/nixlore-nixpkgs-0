From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Sat, 04 Apr 2026 00:11:01 +0000
Message-ID: <506426.c4185749608@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426#issuecomment-4185749608
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506426`
Commit: `c928e9c40b5dfdf1bb17b51befd614b3bda6fcbb`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python314Packages.docling-jobkit
- python314Packages.docling-jobkit.dist
- python314Packages.docling-serve
- python314Packages.docling-serve.dist

  :white_check_mark: 18 packages built:

- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python314Packages.docling
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist
- python314Packages.docling-mcp
- python314Packages.docling-mcp.dist
- python314Packages.docling-parse
- python314Packages.docling-parse.dist
- python314Packages.docling.dist

---

Error logs: `x86_64-linux`

python313Packages.docling-jobkit
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.8.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_jobkit-1.8.1...OK
Repacking wheel as ./docling_jobkit-1.8.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.8.1-py3-none-any.whl
  - fastparquet~=2024.11 not satisfied by version 2025.12.0</pre>
