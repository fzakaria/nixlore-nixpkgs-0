From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.0.10.1 -> 3.1.6.2
Date: Sat, 11 Oct 2025 01:44:51 +0000
Message-ID: <449672.c3392728601@nixpkgs.nixlore.dev>
In-Reply-To: <449672@nixpkgs.nixlore.dev>
References: <449672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449672#issuecomment-3392728601
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449672`
Commit: `9459a994d390bcebb98a8c03033e1ce245b6a4bb`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- blender
- blender-hip
- blendfarm
- meshlab
- meshlab-unstable
- python312Packages.openusd
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.openusd

  :white_check_mark: 53 packages built:

- arrow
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
- gpupad
- materialx (python313Packages.materialx)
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
- python313Packages.f3d
- python313Packages.f3d.man

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- colmap
- embree
- f3d
- meshlab
- meshlab-unstable
- openusd
- python312Packages.f3d
- python312Packages.openusd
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

python312Packages.openusd
<pre>[3149/4282] Building CXX object pxr/usdImaging/plugin/sdrGlslfx/CMakeFiles/sdrGlslfx.dir/parserPlugin.cpp.o
[3150/4282] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/lightLinkingSceneIndex.cpp.o
[3151/4282] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/renderSettingsFilteringSceneIndex.cpp.o
[3152/4282] Building CXX object pxr/usd/plugin/sdrOsl/CMakeFiles/sdrOsl.dir/oslParser.cpp.o
[3153/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/unitTestDelegate.cpp.o
In file included from /build/source/pxr/imaging/hd/unitTestDelegate.cpp:7:
In member function ‘pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer&amp; pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer::operator=(pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer&amp;&amp;)’,
    inlined from ‘void pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::AddInstancer(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::GfMatrix4f&amp;)’ at /build/source/pxr/imaging/hd/unitTestDelegate.cpp:338:34:
/build/source/pxr/imaging/hd/unitTestDelegate.h:477:12: warning: ‘&lt;anonymous&gt;.pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer::rootTransform’ is used uninitialized [-Wuninitialized]
  477 |     struct _Instancer {
      |            ^~~~~~~~~~
/build/source/pxr/imaging/hd/unitTestDelegate.cpp: In member function ‘void pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::AddInstancer(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::GfMatrix4f&amp;)’:
/build/source/pxr/imaging/hd/unitTestDelegate.cpp:338:34: note: ‘&lt;anonymous&gt;’ declared here
  338 |     _instancers[id] = _Instancer();
      |                                  ^
[3154/4282] Building CXX object pxr/imaging/hdGp/CMakeFiles/hdGp.dir/generativeProceduralResolvingSceneIndex.cpp.o
[3155/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/retainedDataSource.cpp.o
[3156/4282] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/velocityMotionResolvingSceneIndex.cpp.o
[3157/4282] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/pinnedCurveExpandingSceneIndex.cpp.o
ninja: build stopped: subcommand failed.</pre>

python313Packages.openusd
<pre>[3179/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/curves.cpp.o
[3180/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/hermiteCurves.cpp.o
[3181/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/cylinder.cpp.o
[3182/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/gprim.cpp.o
[3183/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/constraintTarget.cpp.o
[3184/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/boundable.cpp.o
[3185/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/motionAPI.cpp.o
[3186/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/mesh.cpp.o
[3187/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/xformCache.cpp.o
[3188/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/cone.cpp.o
[3189/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/boundableComputeExtent.cpp.o
[3190/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/scope.cpp.o
[3191/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/basisCurves.cpp.o
[3192/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/imageable.cpp.o
[3193/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/camera.cpp.o
[3194/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/xformOp.cpp.o
[3195/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/pointBased.cpp.o
[3196/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/primvarsAPI.cpp.o
[3197/4282] Building CXX object pxr/usd/usdGeom/CMakeFiles/usdGeom.dir/primvar.cpp.o
ninja: build stopped: subcommand failed.</pre>
