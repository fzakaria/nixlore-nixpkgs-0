From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.11.10 -> 0.11.11
Date: Thu, 07 May 2026 16:50:23 +0000
Message-ID: <517675.c4399162441@nixpkgs.nixlore.dev>
In-Reply-To: <517675@nixpkgs.nixlore.dev>
References: <517675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517675#issuecomment-4399162441
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517675`
Commit: `6ec89cd6263a9e88a4e0cdc0c844f5f05c1cdf06`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)

  :white_check_mark: 39 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- fromager
- fromager.dist
- gcovr
- gcovr.dist
- hatch (python313Packages.hatch)
- hatch.dist (python313Packages.hatch.dist)
- ki
- ki.dist
- mistral-vibe
- mistral-vibe.dist
- mnemosyne
- mnemosyne.dist
- openllm
- openllm.dist
- python313Packages.ipycanvas
- python313Packages.ipycanvas.dist
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.uv
- python313Packages.uv.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.hatch
- python314Packages.hatch.dist
- python314Packages.ipycanvas
- python314Packages.ipycanvas.dist
- python314Packages.nox
- python314Packages.nox.dist
- python314Packages.uv
- python314Packages.uv.dist
- servo
- uv
- windmill

---

Error logs: `x86_64-linux`

prefect
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built prefect-3.5.0-py3-none-any.whl
Finished creating a wheel...
/build/prefect-3.5.0/dist /build/prefect-3.5.0
Unpacking to: unpacked/prefect-3.5.0...OK
Repacking wheel as ./prefect-3.5.0-py3-none-any.whl...OK
/build/prefect-3.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.5.0-py3-none-any.whl
  - pytz&lt;2026,&gt;=2021.1 not satisfied by version 2026.1.post1
  - whenever&lt;0.10.0,&gt;=0.7.3 not satisfied by version 0.10.0</pre>
