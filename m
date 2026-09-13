From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispc: fix riscv64-linux build
Date: Sun, 13 Sep 2026 15:15:01 +0000
Message-ID: <562779.c5654129281@nixpkgs.nixlore.dev>
In-Reply-To: <562779@nixpkgs.nixlore.dev>
References: <562779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562779#issuecomment-5654129281
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562779`
Commit: `f50fff8cfdc3ce0322348afa4b832965d89a30c6`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- rimsort
- vtk_9_6

  :white_check_mark: 67 packages built:

- arrow
- bambuddy
- blender
- blendfarm
- embree
- exhibit
- f3d
- find-billy
- godot (godotPackages.godot, godotPackages_4.godot, godotPackages_4_7.godot, godot_4, godot_4_7)
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_7.godot-mono, godot_4-mono, godot_4_7-mono)
- godotPackages.export-template (godotPackages_4.export-template, godotPackages_4_7.export-template)
- godotPackages.export-template-mono (godotPackages_4.export-template-mono, godotPackages_4_7.export-template-mono)
- godotPackages_4_3.export-template
- godotPackages_4_3.export-template-mono
- godot_4_3 (godotPackages_4_3.godot)
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godotPackages_4_4.export-template
- godotPackages_4_4.export-template-mono
- godot_4_4 (godotPackages_4_4.godot)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godotPackages_4_5.export-template
- godotPackages_4_5.export-template-mono
- godot_4_5 (godotPackages_4_5.godot)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godotPackages_4_6.export-template
- godotPackages_4_6.export-template-mono
- godot_4_6 (godotPackages_4_6.godot)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- godsvg
- inkscape-extensions.inkstitch
- ispc
- material-maker
- meshlab
- opengamepadui
- openimagedenoise
- openusd
- pixelorama
- python313Packages.alphashape
- python313Packages.brax
- python313Packages.embreex
- python313Packages.emmiai-noether
- python313Packages.f3d
- python313Packages.fslpy
- python313Packages.gdsfactory
- python313Packages.manifold3d
- python313Packages.mujoco-mjx
- python313Packages.openusd
- python313Packages.pymeshlab
- python313Packages.pyrender
- python313Packages.trimesh
- python313Packages.viser
- python313Packages.yourdfpy
- python314Packages.alphashape
- python314Packages.embreex
- python314Packages.emmiai-noether
- python314Packages.f3d
- python314Packages.fslpy
- python314Packages.manifold3d
- python314Packages.mujoco-mjx
- python314Packages.openusd
- python314Packages.pymeshlab
- python314Packages.pyrender
- python314Packages.trimesh
- python314Packages.viser
- python314Packages.yourdfpy
- rbdoom-3-bfg
- todds

---

vtk_9_6
<pre>
  Targets not yet defined: usd_m, boost, python, arch, tf, gf, js, trace,
  work, plug, vt, ts, ar, kind, sdf, sdr, pcp, usd, usdGeom, usdVol,
  usdMedia, usdShade, usdLux, usdProc, usdRender, usdHydra, usdRi,
  usdSemantics, usdSkel, usdUI, usdUtils, usdPhysics, usdAbc, usdDraco,
  sdrOsl, usdShaders, vdf, ef, esf, esfUsd, exec, execUsd, execGeom, execIr,
  usdValidation, usdGeomValidators, usdPhysicsValidators, usdShadeValidators,
  usdSkelValidators, usdUtilsValidators, garch, hf, hio, cameraUtil, pxOsd,
  geomUtil, glf, hgi, hgiGL, hgiInterop, hd, hdar, hdGp, hdsi, hdSt, hdx,
  hdStorm, hdEmbree, hioOpenEXR, hioAvif, usdImaging, usdImagingGL,
  usdProcImaging, usdSkelImaging, usdVolImaging, usdAppUtils, usdviewq,
  sdrGlslfx

Call Stack (most recent call first):
  /nix/store/2hk02fir59p3cra47crm2qk5wcjzx4dy-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
