From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.embreex: revert drop, 2.17.7.post6 -> 4.4.0
Date: Sat, 02 May 2026 17:46:43 +0000
Message-ID: <513402.c4364382480@nixpkgs.nixlore.dev>
In-Reply-To: <513402@nixpkgs.nixlore.dev>
References: <513402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513402#issuecomment-4364382480
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513402`
Commit: `5a6c1f5e534d3fe0f1bc2d535400eed9b51770dd`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- cura
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.viser
- python314Packages.viser.dist

  :white_check_mark: 31 packages built:

- inkscape-extensions.inkstitch
- python313Packages.embreex
- python313Packages.embreex.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.manifold3d
- python313Packages.manifold3d.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.trimesh
- python313Packages.trimesh.dist
- python313Packages.yourdfpy
- python313Packages.yourdfpy.dist
- python314Packages.embreex
- python314Packages.embreex.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.manifold3d
- python314Packages.manifold3d.dist
- python314Packages.mujoco-mjx
- python314Packages.mujoco-mjx.dist
- python314Packages.pyrender
- python314Packages.pyrender.dist
- python314Packages.trimesh
- python314Packages.trimesh.dist
- python314Packages.yourdfpy
- python314Packages.yourdfpy.dist

---

Error logs: `x86_64-linux`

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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/aw54p6zhmy3dgs3jcbv0g4p159im5c8c-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/utils.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
cp: cannot stat &#x27;yarn.lock&#x27;: No such file or directory</pre>
