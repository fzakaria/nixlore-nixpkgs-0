From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.gensim: 4.3.3 -> 4.4.0, python3Packages.cltk: 1.5.0 -> 2.0.4
Date: Tue, 18 Nov 2025 18:00:44 +0000
Message-ID: <462893.c3548903752@nixpkgs.nixlore.dev>
In-Reply-To: <462893@nixpkgs.nixlore.dev>
References: <462893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462893#issuecomment-3548903752
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462893`
Commit: [`6c9ab1ad278f04ae5f8cb009ed0d356f11cedb31`](https://github.com/NixOS/nixpkgs/commit/6c9ab1ad278f04ae5f8cb009ed0d356f11cedb31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c9ab1ad278f04ae5f8cb009ed0d356f11cedb31..pull/462893/head))
Merge: [`5cd95f6775071ddf791c7dd82aa417258c6c3902`](https://github.com/NixOS/nixpkgs/commit/5cd95f6775071ddf791c7dd82aa417258c6c3902)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/19474506749

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.graphrag
- python312Packages.graphrag.dist
- python312Packages.graspologic
- python312Packages.graspologic.dist

  :white_check_mark: 28 packages built:

- python312Packages.bpemb
- python312Packages.bpemb.dist
- python312Packages.cltk
- python312Packages.cltk.dist
- python312Packages.fuzzytm
- python312Packages.fuzzytm.dist
- python312Packages.gensim
- python312Packages.gensim.dist
- python312Packages.natasha
- python312Packages.natasha.dist
- python312Packages.navec
- python312Packages.navec.dist
- python312Packages.slovnet
- python312Packages.slovnet.dist
- python313Packages.bpemb
- python313Packages.bpemb.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.fuzzytm
- python313Packages.fuzzytm.dist
- python313Packages.gensim
- python313Packages.gensim.dist
- python313Packages.natasha
- python313Packages.natasha.dist
- python313Packages.navec
- python313Packages.navec.dist
- python313Packages.slovnet
- python313Packages.slovnet.dist

---

Error logs: `x86_64-linux`

python312Packages.graspologic
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 3.4.1
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built graspologic-3.4.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/graspologic-3.4.1...OK
Repacking wheel as ./graspologic-3.4.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for graspologic-3.4.1-py3-none-any.whl
  - numpy&lt;2.0.0,&gt;=1.26.4 not satisfied by version 2.3.4</pre>

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- python312Packages.bpemb
- python312Packages.bpemb.dist
- python312Packages.cltk
- python312Packages.cltk.dist
- python312Packages.fuzzytm
- python312Packages.fuzzytm.dist
- python312Packages.gensim
- python312Packages.gensim.dist
- python312Packages.natasha
- python312Packages.natasha.dist
- python312Packages.navec
- python312Packages.navec.dist
- python312Packages.slovnet
- python312Packages.slovnet.dist
- python313Packages.bpemb
- python313Packages.bpemb.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.fuzzytm
- python313Packages.fuzzytm.dist
- python313Packages.gensim
- python313Packages.gensim.dist
- python313Packages.natasha
- python313Packages.natasha.dist
- python313Packages.navec
- python313Packages.navec.dist
- python313Packages.slovnet
- python313Packages.slovnet.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python312Packages.cltk
- python312Packages.cltk.dist
- python312Packages.graphrag
- python312Packages.graphrag.dist
- python312Packages.graspologic
- python312Packages.graspologic.dist
- python313Packages.cltk
- python313Packages.cltk.dist

  :white_check_mark: 20 packages built:

- python312Packages.bpemb
- python312Packages.bpemb.dist
- python312Packages.gensim
- python312Packages.gensim.dist
- python312Packages.natasha
- python312Packages.natasha.dist
- python312Packages.navec
- python312Packages.navec.dist
- python312Packages.slovnet
- python312Packages.slovnet.dist
- python313Packages.bpemb
- python313Packages.bpemb.dist
- python313Packages.gensim
- python313Packages.gensim.dist
- python313Packages.natasha
- python313Packages.natasha.dist
- python313Packages.navec
- python313Packages.navec.dist
- python313Packages.slovnet
- python313Packages.slovnet.dist

---

Error logs: `x86_64-darwin`

python312Packages.graspologic
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 3.4.1
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built graspologic-3.4.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-7125-1044067666/source/dist /nix/build/nix-7125-1044067666/source
Unpacking to: unpacked/graspologic-3.4.1...OK
Repacking wheel as ./graspologic-3.4.1-py3-none-any.whl...OK
/nix/build/nix-7125-1044067666/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for graspologic-3.4.1-py3-none-any.whl
  - numpy&lt;2.0.0,&gt;=1.26.4 not satisfied by version 2.3.4</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python312Packages.cltk
- python312Packages.cltk.dist
- python312Packages.graphrag
- python312Packages.graphrag.dist
- python312Packages.graspologic
- python312Packages.graspologic.dist
- python313Packages.cltk
- python313Packages.cltk.dist

  :white_check_mark: 20 packages built:

- python312Packages.bpemb
- python312Packages.bpemb.dist
- python312Packages.gensim
- python312Packages.gensim.dist
- python312Packages.natasha
- python312Packages.natasha.dist
- python312Packages.navec
- python312Packages.navec.dist
- python312Packages.slovnet
- python312Packages.slovnet.dist
- python313Packages.bpemb
- python313Packages.bpemb.dist
- python313Packages.gensim
- python313Packages.gensim.dist
- python313Packages.natasha
- python313Packages.natasha.dist
- python313Packages.navec
- python313Packages.navec.dist
- python313Packages.slovnet
- python313Packages.slovnet.dist

---

Error logs: `aarch64-darwin`

python312Packages.graspologic
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 3.4.1
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built graspologic-3.4.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-8158-3990122054/source/dist /nix/build/nix-8158-3990122054/source
Unpacking to: unpacked/graspologic-3.4.1...OK
Repacking wheel as ./graspologic-3.4.1-py3-none-any.whl...OK
/nix/build/nix-8158-3990122054/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for graspologic-3.4.1-py3-none-any.whl
  - numpy&lt;2.0.0,&gt;=1.26.4 not satisfied by version 2.3.4</pre>
