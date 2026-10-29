From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.chromadb: update dependencies
Date: Thu, 29 Oct 2026 19:25:08 +0000
Message-ID: <580508.c6506273343@nixpkgs.nixlore.dev>
In-Reply-To: <580508@nixpkgs.nixlore.dev>
References: <580508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580508#issuecomment-6506273343
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580508 --checkout commit`
Commit: `f5d500835edf59e435a8f5be5e55bee83de82592`

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- seagoat
- vectorcode
- vimPlugins.vectorcode-nvim

  ✅ 7 packages built:

- python313Packages.chromadb
- python313Packages.langchain-chroma
- python314Packages.chromadb
- python314Packages.langchain-chroma
- python314Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma
- open-webui

---

seagoat
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built seagoat-1.2.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-83925-1851536220/source/dist /nix/var/nix/builds/nix-83925-1851536220/source
Unpacking to: unpacked/seagoat-1.2.0...OK
Repacking wheel as ./seagoat-1.2.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-83925-1851536220/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for seagoat-1.2.0-py3-none-any.whl
  - mcp&lt;2.0.0,&gt;=1.26.0 not satisfied by version 2.3.0
  - setuptools not installed</pre>
