From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uproot: 5.6.4 -> 5.6.6
Date: Mon, 22 Sep 2025 11:25:30 +0000
Message-ID: <444626.c3318392448@nixpkgs.nixlore.dev>
In-Reply-To: <444626@nixpkgs.nixlore.dev>
References: <444626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444626#issuecomment-3318392448
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444626`
Commit: `dbf6982f435b54a9889d3cbb8c1326166a4cf3e0`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 8 packages built:

- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist

---
### `aarch64-linux`

  :x: 20 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 8 packages built:

- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist

---
### `x86_64-darwin`

  :x: 20 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 8 packages built:

- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist

---
### `aarch64-darwin`

  :x: 20 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 8 packages built:

- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist

---

Error logs: `x86_64-linux`

python312Packages.dask-awkward
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2025.5.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built dask_awkward-2025.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
  - dask&lt;2025.4.0,&gt;=2023.04.0 not satisfied by version 2025.7.0</pre>

---

Error logs: `aarch64-linux`

python312Packages.dask-awkward
<pre>setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/test_utils.py&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2025.5.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built dask_awkward-2025.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
  - dask&lt;2025.4.0,&gt;=2023.04.0 not satisfied by version 2025.7.0</pre>

---

Error logs: `x86_64-darwin`

python312Packages.dask-awkward
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/test_utils.py&quot;
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2025.5.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built dask_awkward-2025.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
  - dask&lt;2025.4.0,&gt;=2023.04.0 not satisfied by version 2025.7.0</pre>

---

Error logs: `aarch64-darwin`

python312Packages.dask-awkward
<pre>setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/test_utils.py&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2025.5.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built dask_awkward-2025.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
  - dask&lt;2025.4.0,&gt;=2023.04.0 not satisfied by version 2025.7.0</pre>
