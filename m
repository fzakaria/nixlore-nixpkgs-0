From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.awkward: 2.8.5 -> 2.8.9
Date: Fri, 26 Sep 2025 12:04:05 +0000
Message-ID: <429815.c3338350365@nixpkgs.nixlore.dev>
In-Reply-To: <429815@nixpkgs.nixlore.dev>
References: <429815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429815#issuecomment-3338350365
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429815`
Commit: `63c323346948d2356ee9f038ba1bcd6f413b6a38`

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

  :white_check_mark: 24 packages built:

- python312Packages.awkward
- python312Packages.awkward-cpp
- python312Packages.awkward-cpp.dist
- python312Packages.awkward-pandas
- python312Packages.awkward-pandas.dist
- python312Packages.awkward.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python313Packages.awkward
- python313Packages.awkward-cpp
- python313Packages.awkward-cpp.dist
- python313Packages.awkward-pandas
- python313Packages.awkward-pandas.dist
- python313Packages.awkward.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist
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
