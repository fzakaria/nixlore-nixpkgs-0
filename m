From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.conda-libmamba-solver: fix build
Date: Mon, 23 Mar 2026 19:02:19 +0000
Message-ID: <502423.c4113013771@nixpkgs.nixlore.dev>
In-Reply-To: <502423@nixpkgs.nixlore.dev>
References: <502423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502423#issuecomment-4113013771
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures seem to be unrelated to this change.

## `nixpkgs-review` result for [#502423](https://github.com/NixOS/nixpkgs/pull/502423)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502423`
Commit: [`270c8ea3af6e540ea94d3dfea2d68086f53d809a`](https://github.com/NixOS/nixpkgs/commit/270c8ea3af6e540ea94d3dfea2d68086f53d809a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/270c8ea3af6e540ea94d3dfea2d68086f53d809a..pull/502423/head))
Merge: [`a6d5c611d4e62459d50f91f76bd02d77a5e7fdc1`](https://github.com/NixOS/nixpkgs/commit/a6d5c611d4e62459d50f91f76bd02d77a5e7fdc1)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23454635738

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 4 packages built:

- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist

---

Error logs: `x86_64-linux`

python313Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/build/conda-26.1.0/dist /build/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/build/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 4 packages built:

- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist

---

Error logs: `aarch64-linux`

python313Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/build/conda-26.1.0/dist /build/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/build/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 4 packages built:

- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist

---

Error logs: `x86_64-darwin`

python313Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-7578-2938262471/conda-26.1.0/dist /nix/build/nix-7578-2938262471/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/nix/build/nix-7578-2938262471/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>

python314Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-7578-2938262470/conda-26.1.0/dist /nix/build/nix-7578-2938262470/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/nix/build/nix-7578-2938262470/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 4 packages built:

- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist

---

Error logs: `aarch64-darwin`

python313Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-5623-1411971658/conda-26.1.0/dist /nix/build/nix-5623-1411971658/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/nix/build/nix-5623-1411971658/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>

python314Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-5623-1411971659/conda-26.1.0/dist /nix/build/nix-5623-1411971659/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/nix/build/nix-5623-1411971659/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>
