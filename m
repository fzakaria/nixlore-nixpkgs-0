From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trimesh: 4.11.3 -> 4.11.5
Date: Sat, 28 Mar 2026 07:26:45 +0000
Message-ID: <503621.c4147522108@nixpkgs.nixlore.dev>
In-Reply-To: <503621@nixpkgs.nixlore.dev>
References: <503621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503621#issuecomment-4147522108
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503621`
Commit: `60fb08540f5852b0f3b4cbca769135f5b08cf9c4`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.viser
- python314Packages.viser.dist

  :white_check_mark: 17 packages built:

- inkscape-extensions.inkstitch
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.manifold3d
- python313Packages.manifold3d.dist
- python313Packages.trimesh
- python313Packages.trimesh.dist
- python313Packages.yourdfpy
- python313Packages.yourdfpy.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.manifold3d
- python314Packages.manifold3d.dist
- python314Packages.trimesh
- python314Packages.trimesh.dist
- python314Packages.yourdfpy
- python314Packages.yourdfpy.dist

---

Error logs: `aarch64-darwin`

python313Packages.viser
<pre>Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/aw54p6zhmy3dgs3jcbv0g4p159im5c8c-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/utils.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
cp: cannot stat 'yarn.lock': No such file or directory</pre>

Failures seem to be unrelated.
