From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.trimesh: 4.12.2 -> 5.0.0
Date: Sat, 01 Aug 2026 01:50:05 +0000
Message-ID: <547943.c5148935043@nixpkgs.nixlore.dev>
In-Reply-To: <547943@nixpkgs.nixlore.dev>
References: <547943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547943#issuecomment-5148935043
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547943 --extra-nixpkgs-config '{  }'`
Commit: `5a6b8df5d22b40b850fe2cdf8dc84e948e092f41`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.crawl4ai
- python313Packages.crawl4ai.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.crawl4ai
- python314Packages.crawl4ai.dist
- python314Packages.viser
- python314Packages.viser.dist

  :white_check_mark: 34 packages built:

- bambuddy
- inkscape-extensions.inkstitch
- python313Packages.alphashape
- python313Packages.alphashape.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.emmiai-noether
- python313Packages.emmiai-noether.dist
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
- python313Packages.yourdfpy
- python313Packages.yourdfpy.dist
- python314Packages.alphashape
- python314Packages.alphashape.dist
- python314Packages.emmiai-noether
- python314Packages.emmiai-noether.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.manifold3d
- python314Packages.manifold3d.dist
- python314Packages.pyrender
- python314Packages.pyrender.dist
- python314Packages.trimesh
- python314Packages.trimesh.dist
- python314Packages.yourdfpy
- python314Packages.yourdfpy.dist

---

Error logs: `x86_64-linux`

python313Packages.viser
<pre>[compress-html] index.html: 5876.4 KiB -&gt; 2820.4 KiB
computing gzip size...
build/index.html  2,888.09 kB │ gzip: 2,186.14 kB
✓ built in 12.76s
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built viser-1.0.30-py3-none-any.whl
Finished creating a wheel...
~/source/dist ~/source
Unpacking to: unpacked/viser-1.0.30...OK
Repacking wheel as ./viser-1.0.30-py3-none-any.whl...OK
~/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for viser-1.0.30-py3-none-any.whl
  - trimesh&lt;5.0.0,&gt;=3.21.7 not satisfied by version 5.0.0</pre>

python314Packages.viser
<pre>[compress-html] index.html: 5876.4 KiB -&gt; 2820.4 KiB
computing gzip size...
build/index.html  2,888.09 kB │ gzip: 2,186.14 kB
✓ built in 12.69s
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built viser-1.0.30-py3-none-any.whl
Finished creating a wheel...
~/source/dist ~/source
Unpacking to: unpacked/viser-1.0.30...OK
Repacking wheel as ./viser-1.0.30-py3-none-any.whl...OK
~/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for viser-1.0.30-py3-none-any.whl
  - trimesh&lt;5.0.0,&gt;=3.21.7 not satisfied by version 5.0.0</pre>
