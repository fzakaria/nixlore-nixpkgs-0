From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycrdt: 0.12.32 -> 0.12.37
Date: Mon, 29 Sep 2025 20:40:05 +0000
Message-ID: <447217.c3348973949@nixpkgs.nixlore.dev>
In-Reply-To: <447217@nixpkgs.nixlore.dev>
References: <447217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447217#issuecomment-3348973949
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447217`
Commit: `dfb98b618b0ae9a257c6effe29642830651c788a`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist

  :white_check_mark: 12 packages built:

- lasuite-docs
- lasuite-docs.dist
- open-webui
- open-webui.dist
- python312Packages.jupyter-ydoc
- python312Packages.jupyter-ydoc.dist
- python312Packages.pycrdt
- python312Packages.pycrdt.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt.dist

---

Error logs: `x86_64-linux`

python312Packages.pycrdt-websocket
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pycrdt_websocket-0.16.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pycrdt_websocket-0.16.0-py3-none-any.whl
  - pycrdt-store not installed</pre>
