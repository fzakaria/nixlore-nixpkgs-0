From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries and binaries
Date: Fri, 14 Aug 2026 11:39:42 +0000
Message-ID: <551056.c5292867881@nixpkgs.nixlore.dev>
In-Reply-To: <551056@nixpkgs.nixlore.dev>
References: <551056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551056#issuecomment-5292867881
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551056`
Commit: `b58883fe36875fe0dcbb4c277a77218563d19c50`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.otter-grader
- python314Packages.otter-grader
- sage
- sageWithDoc

  :white_check_mark: 19 packages built:

- git-unroll
- macaulay2
- python313Packages.cnvkit
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- rstudio
- rstudioWrapper
- spip
- vscode-extensions.reditorsupport.r

---

python313Packages.otter-grader
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built otter_grader-6.1.6-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-53823-3069181192/source/dist /nix/var/nix/builds/nix-53823-3069181192/source
Unpacking to: unpacked/otter_grader-6.1.6...OK
Repacking wheel as ./otter_grader-6.1.6-py3-none-any.whl...OK
/nix/var/nix/builds/nix-53823-3069181192/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for otter_grader-6.1.6-py3-none-any.whl
  - wrapt&lt;2.0.0,&gt;=1.16.0 not satisfied by version 2.2.2</pre>

python314Packages.otter-grader
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built otter_grader-6.1.6-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-53823-3069181193/source/dist /nix/var/nix/builds/nix-53823-3069181193/source
Unpacking to: unpacked/otter_grader-6.1.6...OK
Repacking wheel as ./otter_grader-6.1.6-py3-none-any.whl...OK
/nix/var/nix/builds/nix-53823-3069181193/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for otter_grader-6.1.6-py3-none-any.whl
  - wrapt&lt;2.0.0,&gt;=1.16.0 not satisfied by version 2.2.2</pre>
