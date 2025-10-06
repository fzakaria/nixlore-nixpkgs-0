From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.questionary, python3Packages.kantoku, commitizen: fixes
Date: Mon, 06 Oct 2025 00:32:16 +0000
Message-ID: <448944.c3369568812@nixpkgs.nixlore.dev>
In-Reply-To: <448944@nixpkgs.nixlore.dev>
References: <448944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448944#issuecomment-3369568812
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448944`
Commit: `acf049cb7be91bf30ecd5ae2dd2f48a30f570803`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- maubot
- maubot.dist
- python312Packages.maubot
- python312Packages.maubot.dist
- python313Packages.maubot
- python313Packages.maubot.dist

  :x: 6 packages failed to build:

- commitizen
- commitizen.dist
- python312Packages.qiling
- python312Packages.qiling.dist
- python313Packages.qiling
- python313Packages.qiling.dist

  :white_check_mark: 50 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- audible-cli
- audible-cli.dist
- beatprints
- beatprints.dist
- bump-my-version (python313Packages.bump-my-version)
- bump-my-version.dist (python313Packages.bump-my-version.dist)
- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- harlequin
- harlequin.dist
- myjwt (python313Packages.myjwt)
- myjwt.dist (python313Packages.myjwt.dist)
- phase-cli
- phase-cli.dist
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.bump-my-version
- python312Packages.bump-my-version.dist
- python312Packages.copier
- python312Packages.copier-template-tester
- python312Packages.copier-template-tester.dist
- python312Packages.copier.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.myjwt
- python312Packages.myjwt.dist
- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
- python312Packages.questionary
- python312Packages.questionary.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.mypy-boto3-builder
- python313Packages.mypy-boto3-builder.dist
- python313Packages.questionary
- python313Packages.questionary.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- tockloader
- tockloader.dist
- trak
- trak.dist

---

Error logs: `x86_64-linux`

commitizen
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built commitizen-4.9.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/commitizen-4.9.1...OK
Repacking wheel as ./commitizen-4.9.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for commitizen-4.9.1-py3-none-any.whl
  - prompt-toolkit!=3.0.52 not satisfied by version 3.0.52</pre>
