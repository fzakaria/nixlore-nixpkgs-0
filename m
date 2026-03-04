From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.5.0 -> 1.5.2
Date: Wed, 04 Mar 2026 23:12:29 +0000
Message-ID: <496709.c4000891669@nixpkgs.nixlore.dev>
In-Reply-To: <496709@nixpkgs.nixlore.dev>
References: <496709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496709#issuecomment-4000891669
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496709`
Commit: `36fd95301e5d9ec3cfed00af452798a45615ded1`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- seagoat
- seagoat.dist

  :white_check_mark: 10 packages built:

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

Error logs: `aarch64-darwin`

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
/nix/var/nix/b/08srjw7k74mil9kqg0f40jkn6i/source/dist /nix/var/nix/b/08srjw7k74mil9kqg0f40jkn6i/source
Unpacking to: unpacked/seagoat-1.1.0...OK
Repacking wheel as ./seagoat-1.1.0-py3-none-any.whl...OK
/nix/var/nix/b/08srjw7k74mil9kqg0f40jkn6i/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for seagoat-1.1.0-py3-none-any.whl
  - stop-words&lt;2019.0.0,&gt;=2018.7.23 not satisfied by version 2025.11.4</pre>
