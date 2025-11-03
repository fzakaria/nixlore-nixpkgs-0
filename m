From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.1.6.2 -> 3.1.7.0
Date: Mon, 03 Nov 2025 06:42:19 +0000
Message-ID: <457663.c3479120940@nixpkgs.nixlore.dev>
In-Reply-To: <457663@nixpkgs.nixlore.dev>
References: <457663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457663#issuecomment-3479120940
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457663`
Commit: `8de797d4bf3d636c3351a995e2b0a0ad7d245f5f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gpupad

  :white_check_mark: 59 packages built:

- arrow
- blender
- blender-hip
- blendfarm
- colmap
- colmapWithCuda
- embree
- exhibit
- f3d
- f3d.man
- find-billy
- godot (godotPackages.godot, godotPackages_4.godot, godotPackages_4_5.godot, godot_4, godot_4_5)
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_5.godot-mono, godot_4-mono, godot_4_5-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_5.godot-mono.debug, godot_4-mono.debug, godot_4_5-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_5.godot-mono.man, godot_4-mono.man, godot_4_5-mono.man)
- godot.debug (godotPackages.godot.debug, godotPackages_4.godot.debug, godotPackages_4_5.godot.debug, godot_4.debug, godot_4_5.debug)
- godot.man (godotPackages.godot.man, godotPackages_4.godot.man, godotPackages_4_5.godot.man, godot_4.man, godot_4_5.man)
- godotPackages.export-template (godotPackages_4.export-template, godotPackages_4_5.export-template)
- godotPackages.export-template-mono (godotPackages_4.export-template-mono, godotPackages_4_5.export-template-mono)
- godotPackages.export-template-mono.debug (godotPackages_4.export-template-mono.debug, godotPackages_4_5.export-template-mono.debug)
- godotPackages.export-template.debug (godotPackages_4.export-template.debug, godotPackages_4_5.export-template.debug)
- godotPackages_4_3.export-template
- godotPackages_4_3.export-template-mono
- godotPackages_4_3.export-template-mono.debug
- godotPackages_4_3.export-template.debug
- godot_4_3 (godotPackages_4_3.godot)
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_3-mono.debug (godotPackages_4_3.godot-mono.debug)
- godot_4_3-mono.man (godotPackages_4_3.godot-mono.man)
- godot_4_3.debug (godotPackages_4_3.godot.debug)
- godot_4_3.man (godotPackages_4_3.godot.man)
- godotPackages_4_4.export-template
- godotPackages_4_4.export-template-mono
- godotPackages_4_4.export-template-mono.debug
- godotPackages_4_4.export-template.debug
- godot_4_4 (godotPackages_4_4.godot)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_4-mono.debug (godotPackages_4_4.godot-mono.debug)
- godot_4_4-mono.man (godotPackages_4_4.godot-mono.man)
- godot_4_4.debug (godotPackages_4_4.godot.debug)
- godot_4_4.man (godotPackages_4_4.godot.man)
- materialx (python313Packages.materialx)
- meshlab
- opengamepadui
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- openusd
- osl
- pixelorama
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.materialx
- python312Packages.openusd
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.openusd

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- colmap
- embree
- f3d
- meshlab
- openusd
- python312Packages.f3d
- python312Packages.openusd
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.f3d
- python313Packages.openusd

  :white_check_mark: 7 packages built:

- materialx (python313Packages.materialx)
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- osl
- python312Packages.materialx

---

Error logs: `x86_64-linux`

gpupad
<pre>    glslang::SPVRemapper

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
