From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.13.7 -> 0.13.9
Date: Thu, 19 Nov 2026 00:01:22 +0000
Message-ID: <590097.c6995299391@nixpkgs.nixlore.dev>
In-Reply-To: <590097@nixpkgs.nixlore.dev>
References: <590097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590097#issuecomment-6995299391
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590097`
Commit: `a56de09b40d555402c0e58cb9c86e55a37ff4e70`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 3 packages failed to build:

- crewai
- python314Packages.crewai
- python313Packages.crewai

  ✅ 35 packages built:

- gcovr
- hatch
- python313Packages.amazon-ion
- fromager
- python313Packages.crewai-cli
- anki
- mnemosyne
- ki-ng
- python313Packages.nox
- python313Packages.uv
- python313Packages.py-build-cmake
- python313Packages.comfyui-manager
- python314Packages.amazon-ion
- kirocrew
- python313Packages.kestra
- python314Packages.crewai-cli
- python313Packages.hatch
- python314Packages.kestra
- python314Packages.nox
- python314Packages.py-build-cmake
- python314Packages.uv
- python314Packages.comfyui-manager
- uv
- python314Packages.hatch
- python313Packages.bqplot
- python313Packages.ipycanvas
- python314Packages.bqscales
- mistral-vibe
- python313Packages.bqscales
- python314Packages.ipycanvas
- python314Packages.bqplot
- python313Packages.ipydatagrid
- python314Packages.ipydatagrid
- servo
- windmill

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 3 packages failed to build:

- crewai
- python314Packages.crewai
- python313Packages.crewai

  ✅ 35 packages built:

- hatch
- gcovr
- python313Packages.amazon-ion
- python313Packages.hatch
- python313Packages.crewai-cli
- python313Packages.nox
- python313Packages.py-build-cmake
- python313Packages.uv
- python313Packages.ipycanvas
- python314Packages.amazon-ion
- python313Packages.kestra
- python313Packages.comfyui-manager
- python314Packages.crewai-cli
- fromager
- python313Packages.bqscales
- python314Packages.hatch
- python314Packages.nox
- python314Packages.py-build-cmake
- python314Packages.uv
- python314Packages.comfyui-manager
- uv
- python313Packages.bqplot
- python313Packages.ipydatagrid
- python314Packages.bqplot
- python314Packages.ipydatagrid
- python314Packages.bqscales
- python314Packages.kestra
- mistral-vibe
- python314Packages.ipycanvas
- kirocrew
- servo
- anki
- mnemosyne
- ki-ng
- windmill

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ✅ 32 packages built:

- python313Packages.uv
- python313Packages.hatch
- hatch
- gcovr
- python314Packages.hatch
- python314Packages.comfyui-manager
- python313Packages.crewai-cli
- python314Packages.nox
- python314Packages.bqscales
- python314Packages.uv
- python313Packages.bqscales
- uv
- python314Packages.py-build-cmake
- python313Packages.ipycanvas
- python314Packages.ipycanvas
- python313Packages.nox
- python313Packages.py-build-cmake
- python313Packages.comfyui-manager
- python314Packages.crewai-cli
- python313Packages.bqplot
- python313Packages.ipydatagrid
- fromager
- python314Packages.amazon-ion
- python314Packages.bqplot
- python314Packages.ipydatagrid
- python313Packages.amazon-ion
- kirocrew
- mistral-vibe
- servo
- anki
- ki-ng
- mnemosyne

---

crewai
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built crewai-1.15.18-py3-none-any.whl
Finished creating a wheel...
/build/source/lib/crewai/dist /build/source/lib/crewai
Unpacking to: unpacked/crewai-1.15.18...OK
Repacking wheel as ./crewai-1.15.18-py3-none-any.whl...OK
/build/source/lib/crewai
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for crewai-1.15.18-py3-none-any.whl
  - aiosqlite~=0.21.0 not satisfied by version 0.22.1</pre>

---

crewai
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built crewai-1.15.18-py3-none-any.whl
Finished creating a wheel...
/build/source/lib/crewai/dist /build/source/lib/crewai
Unpacking to: unpacked/crewai-1.15.18...OK
Repacking wheel as ./crewai-1.15.18-py3-none-any.whl...OK
/build/source/lib/crewai
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for crewai-1.15.18-py3-none-any.whl
  - aiosqlite~=0.21.0 not satisfied by version 0.22.1</pre>
