From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fatrop: 0.0.4 -> 1.1.0
Date: Mon, 01 Jun 2026 21:21:20 +0000
Message-ID: <491103.c4596615126@nixpkgs.nixlore.dev>
In-Reply-To: <491103@nixpkgs.nixlore.dev>
References: <491103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491103#issuecomment-4596615126
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491103`
Commit: `dada8c9e081cf8c1f5b9c7db2869afe614f6df98`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.aerosandbox
- python313Packages.neuralfoil
- python314Packages.aerosandbox
- python314Packages.neuralfoil

  :white_check_mark: 25 packages built:

- aligator
- casadi
- crocoddyl
- fatrop
- haskellPackages.casadi-bindings-internal
- mim-solvers
- ndcurves
- pinocchio
- python313Packages.aligator
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.example-robot-data
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.pinocchio
- python313Packages.tsid
- python314Packages.aligator
- python314Packages.casadi
- python314Packages.crocoddyl
- python314Packages.example-robot-data
- python314Packages.mim-solvers
- python314Packages.ndcurves
- python314Packages.pinocchio
- python314Packages.tsid
- tsid

---

python313Packages.aerosandbox
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for AeroSandbox-4.2.8-py3-none-any.whl
  - casadi not installed
  - neuralfoil not installed</pre>
