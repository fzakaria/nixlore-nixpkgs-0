From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.chromadb: remove unused build time only build dependency
Date: Tue, 28 Jul 2026 16:39:42 +0000
Message-ID: <546444.c5107012135@nixpkgs.nixlore.dev>
In-Reply-To: <546444@nixpkgs.nixlore.dev>
References: <546444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546444#issuecomment-5107012135
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546444 --checkout commit`
Commit: `96a0765201e00fcc88ce876781d728d2c80cbf85`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- seagoat

  :white_check_mark: 6 packages built:

- python313Packages.chromadb
- python313Packages.langchain-chroma
- python313Packages.llama-index-vector-stores-chroma
- python314Packages.chromadb
- python314Packages.langchain-chroma
- python314Packages.llama-index-vector-stores-chroma

---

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
/nix/var/nix/b/09abqzsgk2517f0aphxxxxgvpk/source/dist /nix/var/nix/b/09abqzsgk2517f0aphxxxxgvpk/source
Unpacking to: unpacked/seagoat-1.1.0...OK
Repacking wheel as ./seagoat-1.1.0-py3-none-any.whl...OK
/nix/var/nix/b/09abqzsgk2517f0aphxxxxgvpk/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for seagoat-1.1.0-py3-none-any.whl
  - chardet&lt;6.0.0,&gt;=5.2.0 not satisfied by version 6.0.0.post1</pre>
