From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.5.0 -> 1.5.2
Date: Wed, 04 Mar 2026 23:16:13 +0000
Message-ID: <496709.c4000905812@nixpkgs.nixlore.dev>
In-Reply-To: <496709@nixpkgs.nixlore.dev>
References: <496709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496709#issuecomment-4000905812
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496709`
Commit: `36fd95301e5d9ec3cfed00af452798a45615ded1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- seagoat
- seagoat.dist

  :white_check_mark: 14 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- open-webui
- open-webui.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist

---

Error logs: `x86_64-linux`

seagoat
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built seagoat-1.1.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/seagoat-1.1.0...OK
Repacking wheel as ./seagoat-1.1.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for seagoat-1.1.0-py3-none-any.whl
  - stop-words&lt;2019.0.0,&gt;=2018.7.23 not satisfied by version 2025.11.4</pre>
