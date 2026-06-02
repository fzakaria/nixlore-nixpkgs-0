From: "dvcorreia" <dvcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-parse: 5.0.0 -> 6.2.0
Date: Tue, 02 Jun 2026 14:44:14 +0000
Message-ID: <527148.c4603563106@nixpkgs.nixlore.dev>
In-Reply-To: <527148@nixpkgs.nixlore.dev>
References: <527148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527148#issuecomment-4603563106
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527148`
Commit: `6a0500ef9c0bab51a05fb8bc711d5cc0720f91a5`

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

  :white_check_mark: 4 packages built:

- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python314Packages.docling-parse
- python314Packages.docling-parse.dist

---

Error logs: `aarch64-darwin`

docling
<pre>adding &#x27;docling-2.69.1.dist-info/entry_points.txt&#x27;
adding &#x27;docling-2.69.1.dist-info/top_level.txt&#x27;
adding &#x27;docling-2.69.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built docling-2.69.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-25930-353309731/source/dist /nix/var/nix/builds/nix-25930-353309731/source
Unpacking to: unpacked/docling-2.69.1...OK
Repacking wheel as ./docling-2.69.1-py3-none-any.whl...OK
/nix/var/nix/builds/nix-25930-353309731/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling-2.69.1-py3-none-any.whl
  - docling-parse&lt;5.0.0,&gt;=4.7.0 not satisfied by version 6.2.0
  - huggingface-hub&lt;1,&gt;=0.23 not satisfied by version 1.10.2
  - ocrmac not installed
  - typer&lt;0.20.0,&gt;=0.12.5 not satisfied by version 0.24.0
  - polyfactory not installed</pre>

python314Packages.docling
<pre>adding &#x27;docling-2.69.1.dist-info/entry_points.txt&#x27;
adding &#x27;docling-2.69.1.dist-info/top_level.txt&#x27;
adding &#x27;docling-2.69.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built docling-2.69.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-25930-353309732/source/dist /nix/var/nix/builds/nix-25930-353309732/source
Unpacking to: unpacked/docling-2.69.1...OK
Repacking wheel as ./docling-2.69.1-py3-none-any.whl...OK
/nix/var/nix/builds/nix-25930-353309732/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling-2.69.1-py3-none-any.whl
  - docling-parse&lt;5.0.0,&gt;=4.7.0 not satisfied by version 6.2.0
  - huggingface-hub&lt;1,&gt;=0.23 not satisfied by version 1.10.2
  - ocrmac not installed
  - typer&lt;0.20.0,&gt;=0.12.5 not satisfied by version 0.24.0
  - polyfactory not installed</pre>
