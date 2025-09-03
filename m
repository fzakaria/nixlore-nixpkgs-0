From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trimesh: 4.7.4 -> 4.8.1
Date: Wed, 03 Sep 2025 08:57:05 +0000
Message-ID: <439785.c3248320679@nixpkgs.nixlore.dev>
In-Reply-To: <439785@nixpkgs.nixlore.dev>
References: <439785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439785#issuecomment-3248320679
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439785 --extra-nixpkgs-config '{  }'`
Commit: `e253aa2062021eddda3ec13f6a791c257e477e19`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist

  :white_check_mark: 31 packages built:

- inkscape-extensions.inkstitch
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.manifold3d
- python312Packages.manifold3d.dist
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.trimesh
- python312Packages.trimesh.dist
- python312Packages.viser
- python312Packages.viser.dist
- python312Packages.yourdfpy
- python312Packages.yourdfpy.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.manifold3d
- python313Packages.manifold3d.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.trimesh
- python313Packages.trimesh.dist
- python313Packages.viser
- python313Packages.viser.dist
- python313Packages.yourdfpy
- python313Packages.yourdfpy.dist

---

Error logs: `x86_64-linux`

python312Packages.gdsfactory
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gdsfactory-9.12.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gdsfactory-9.12.0...OK
Repacking wheel as ./gdsfactory-9.12.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gdsfactory-9.12.0-py3-none-any.whl
  - kfactory&lt;1.11,&gt;=1.10.1 not satisfied by version 1.12.1</pre>
