From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apache-beam: fix build
Date: Mon, 03 Aug 2026 15:54:22 +0000
Message-ID: <548784.c5168686185@nixpkgs.nixlore.dev>
In-Reply-To: <548784@nixpkgs.nixlore.dev>
References: <548784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548784#issuecomment-5168686185
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548784`
Commit: `2e0346ff9cd741a9e493d50e1ea531656df1a9f6`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.clu
- python313Packages.dm-sonnet
- python313Packages.tensorflow-datasets

  :white_check_mark: 3 packages built:

- python313Packages.apache-beam
- python313Packages.mlcroissant
- python314Packages.apache-beam

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.mlcroissant

  :white_check_mark: 2 packages built:

- python313Packages.apache-beam
- python314Packages.apache-beam

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- python313Packages.mlcroissant

  :white_check_mark: 2 packages built:

- python313Packages.apache-beam
- python314Packages.apache-beam

---

python313Packages.tensorflow-datasets
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tensorflow_datasets
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;tensorflow-datasets&#x27; derivation has version &#x27;4.9.10&#x27; but .dist-info/METADATA specifies version &#x27;4.9.10+nightly&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
