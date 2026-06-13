From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imagecodecs: 2026.3.6 -> 2026.6.26
Date: Sat, 13 Jun 2026 07:49:04 +0000
Message-ID: <530617.c4697911765@nixpkgs.nixlore.dev>
In-Reply-To: <530617@nixpkgs.nixlore.dev>
References: <530617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530617#issuecomment-4697911765
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530617`
Commit: `1189dc78fbda102bc723902cb1125ff3197b44f0`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.swcgeom
- python314Packages.swcgeom

  :white_check_mark: 6 packages built:

- python313Packages.imagecodecs
- python313Packages.multiscale-spatial-image
- python313Packages.ngff-zarr
- python314Packages.imagecodecs
- python314Packages.multiscale-spatial-image
- python314Packages.ngff-zarr

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.swcgeom
- python314Packages.swcgeom

  :white_check_mark: 2 packages built:

- python313Packages.imagecodecs
- python314Packages.imagecodecs

---

python313Packages.swcgeom
<pre>adding &#x27;swcgeom/utils/plotter_3d.py&#x27;
adding &#x27;swcgeom/utils/renderer.py&#x27;
adding &#x27;swcgeom/utils/sdf.py&#x27;
adding &#x27;swcgeom/utils/solid_geometry.py&#x27;
adding &#x27;swcgeom/utils/transforms.py&#x27;
adding &#x27;swcgeom/utils/volumetric_object.py&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/METADATA&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/WHEEL&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/top_level.txt&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built swcgeom-0.21.5-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for swcgeom-0.21.5-cp313-cp313-linux_x86_64.whl
  - imagecodecs==2026.3.6 not satisfied by version 2026.6.6</pre>

python314Packages.swcgeom
<pre>adding &#x27;swcgeom/utils/plotter_3d.py&#x27;
adding &#x27;swcgeom/utils/renderer.py&#x27;
adding &#x27;swcgeom/utils/sdf.py&#x27;
adding &#x27;swcgeom/utils/solid_geometry.py&#x27;
adding &#x27;swcgeom/utils/transforms.py&#x27;
adding &#x27;swcgeom/utils/volumetric_object.py&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/METADATA&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/WHEEL&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/top_level.txt&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built swcgeom-0.21.5-cp314-cp314-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for swcgeom-0.21.5-cp314-cp314-linux_x86_64.whl
  - imagecodecs==2026.3.6 not satisfied by version 2026.6.6</pre>

---

python313Packages.swcgeom
<pre>adding &#x27;swcgeom/utils/plotter_3d.py&#x27;
adding &#x27;swcgeom/utils/renderer.py&#x27;
adding &#x27;swcgeom/utils/sdf.py&#x27;
adding &#x27;swcgeom/utils/solid_geometry.py&#x27;
adding &#x27;swcgeom/utils/transforms.py&#x27;
adding &#x27;swcgeom/utils/volumetric_object.py&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/METADATA&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/WHEEL&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/top_level.txt&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built swcgeom-0.21.5-cp313-cp313-macosx_14_0_arm64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for swcgeom-0.21.5-cp313-cp313-macosx_14_0_arm64.whl
  - imagecodecs==2026.3.6 not satisfied by version 2026.6.6</pre>

python314Packages.swcgeom
<pre>adding &#x27;swcgeom/utils/plotter_3d.py&#x27;
adding &#x27;swcgeom/utils/renderer.py&#x27;
adding &#x27;swcgeom/utils/sdf.py&#x27;
adding &#x27;swcgeom/utils/solid_geometry.py&#x27;
adding &#x27;swcgeom/utils/transforms.py&#x27;
adding &#x27;swcgeom/utils/volumetric_object.py&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/METADATA&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/WHEEL&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/top_level.txt&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built swcgeom-0.21.5-cp314-cp314-macosx_14_0_arm64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for swcgeom-0.21.5-cp314-cp314-macosx_14_0_arm64.whl
  - imagecodecs==2026.3.6 not satisfied by version 2026.6.6</pre>
