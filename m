From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.13.10 -> 0.13.13
Date: Thu, 10 Dec 2026 17:02:12 +0000
Message-ID: <600134.c7593863390@nixpkgs.nixlore.dev>
In-Reply-To: <600134@nixpkgs.nixlore.dev>
References: <600134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600134#issuecomment-7593863390
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600134`
Commit: `e6c47ebcd8876e1928cde4ec26963f4f88d7b3cd`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ✅ 40 packages built:

- fromager
- hatch
- gcovr
- cherry-studio
- ki-ng
- mistral-vibe
- mnemosyne
- anki
- crewai
- python313Packages.amazon-ion
- python313Packages.comfyui-manager
- kirocrew
- python313Packages.bqscales
- python313Packages.hatch
- python313Packages.ipycanvas
- python313Packages.ipydatagrid
- python313Packages.kestra
- python313Packages.nox
- python313Packages.py-build-cmake
- python313Packages.uv
- python314Packages.amazon-ion
- python314Packages.bqplot
- python314Packages.bqscales
- python313Packages.bqplot
- python314Packages.comfyui-manager
- python314Packages.crewai-cli
- python314Packages.hatch
- python314Packages.ipycanvas
- python314Packages.ipydatagrid
- python314Packages.kestra
- python314Packages.nox
- python314Packages.py-build-cmake
- python314Packages.uv
- python313Packages.crewai-cli
- uv
- python313Packages.crewai
- windmill
- servo
- orca-slicer
- python314Packages.crewai

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ✅ 40 packages built:

- gcovr
- hatch
- fromager
- anki
- cherry-studio
- mistral-vibe
- mnemosyne
- ki-ng
- crewai
- kirocrew
- python313Packages.amazon-ion
- python313Packages.comfyui-manager
- python313Packages.crewai-cli
- python313Packages.hatch
- python313Packages.bqplot
- python313Packages.ipycanvas
- python313Packages.ipydatagrid
- python313Packages.nox
- python313Packages.py-build-cmake
- python313Packages.uv
- python313Packages.kestra
- python314Packages.amazon-ion
- python314Packages.bqplot
- python313Packages.bqscales
- python314Packages.crewai
- python314Packages.crewai-cli
- python314Packages.hatch
- python314Packages.ipycanvas
- python314Packages.ipydatagrid
- python314Packages.kestra
- python314Packages.nox
- python314Packages.py-build-cmake
- python314Packages.uv
- python314Packages.comfyui-manager
- uv
- windmill
- servo
- python313Packages.crewai
- python314Packages.bqscales
- orca-slicer

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 1 package failed to build:

- cherry-studio

  ✅ 34 packages built:

- fromager
- gcovr
- hatch
- anki
- python313Packages.amazon-ion
- ki-ng
- mistral-vibe
- kirocrew
- mnemosyne
- python313Packages.bqplot
- python313Packages.ipycanvas
- python313Packages.ipydatagrid
- python313Packages.kestra
- python313Packages.nox
- python313Packages.py-build-cmake
- python313Packages.uv
- python313Packages.comfyui-manager
- python314Packages.amazon-ion
- python313Packages.crewai-cli
- python313Packages.hatch
- python314Packages.crewai-cli
- python314Packages.comfyui-manager
- python314Packages.hatch
- python314Packages.ipycanvas
- python314Packages.kestra
- python314Packages.nox
- python314Packages.py-build-cmake
- python314Packages.uv
- python313Packages.bqscales
- uv
- python314Packages.bqplot
- servo
- python314Packages.bqscales
- python314Packages.ipydatagrid

---

cherry-studio
<pre>
Error: Command failed: pnpm run build:agent-runtimes &amp;&amp; pnpm --filter @cherrystudio/remote-protocol build &amp;&amp; pnpm --filter @cherrystudio/remote-transport build &amp;&amp; pnpm --filter @cherrystudio/system-speech build &amp;&amp; pnpm --filter @cherrystudio/sandbox build
    at genericNodeError (node:internal/errors:986:15)
    at wrappedFn (node:internal/errors:540:14)
    at checkExecSyncError (node:child_process:943:11)
    at execSync (node:child_process:1015:15)
    at file:///nix/var/nix/builds/nix-86406-2295173378/source/scripts/validation/postinstall.mjs:4:3
    at ModuleJob.run (node:internal/modules/esm/module_job:561:25)
    at async node:internal/modules/esm/loader:647:26
    at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:101:5) {
  status: 1,
  signal: null,
  output: [ null, null, null ],
  pid: 94636,
  stdout: null,
  stderr: null
}

Node.js v24.22.3
[ELIFECYCLE] Command failed with exit code 1.</pre>
