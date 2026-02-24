From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{jupytext,mkdock-jupyter,flatlatex}: fixes
Date: Tue, 24 Feb 2026 04:39:29 +0000
Message-ID: <493542.c3948949558@nixpkgs.nixlore.dev>
In-Reply-To: <493542@nixpkgs.nixlore.dev>
References: <493542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493542#issuecomment-3948949558
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493542`
Commit: `731ad55bb4b7064042d3b2cafb7a81742dc8185c`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.euporie
- python313Packages.euporie.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist

  :white_check_mark: 14 packages built:

- nbqa
- nbqa.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.vegafusion
- python313Packages.vegafusion.dist
- python314Packages.jupytext
- python314Packages.jupytext.dist
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-jupyter.dist
- python314Packages.vegafusion
- python314Packages.vegafusion.dist

---

Error logs: `aarch64-darwin`

python313Packages.euporie
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built euporie-2.10.3-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/239d2x9sd6hm07kmlzsxvq38xv/source/dist /nix/var/nix/b/239d2x9sd6hm07kmlzsxvq38xv/source
Unpacking to: unpacked/euporie-2.10.3...OK
Repacking wheel as ./euporie-2.10.3-py3-none-any.whl...OK
/nix/var/nix/b/239d2x9sd6hm07kmlzsxvq38xv/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for euporie-2.10.3-py3-none-any.whl
  - python-code-minimap not installed
  - universal-pathlib~=0.2.1 not satisfied by version 0.3.8</pre>
