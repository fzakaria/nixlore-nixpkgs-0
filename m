From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libultrahdr: init at 1.4.0
Date: Sun, 12 Oct 2025 13:42:01 +0000
Message-ID: <451276.c3394437349@nixpkgs.nixlore.dev>
In-Reply-To: <451276@nixpkgs.nixlore.dev>
References: <451276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451276#issuecomment-3394437349
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451276`
Commit: `7592b0b1a706d521324d695cbd1dc87cf42f0aa5`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- meshlab
- meshlab-unstable
- olive-editor
- opengamepadui
- python312Packages.openusd
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.openusd

  :white_check_mark: 57 packages built:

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
- gpupad
- libultrahdr
- libultrahdr.dev
- materialx (python313Packages.materialx)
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

  :white_check_mark: 9 packages built:

- libultrahdr
- libultrahdr.dev
- materialx (python313Packages.materialx)
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- osl
- python312Packages.materialx

---

Error logs: `x86_64-linux`

opengamepadui
<pre>    |
190 |     fn as_vdf(&amp;self) -&gt; Option&lt;Value&gt; {
    |               ^^^^^            ----- the same lifetime is hidden here
    |               |
    |               the lifetime is elided here
    |
    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `&#x27;_` for type paths
    |
190 |     fn as_vdf(&amp;self) -&gt; Option&lt;Value&lt;&#x27;_&gt;&gt; {
    |                                     ++++

warning: `opengamepadui-core` (lib) generated 34 warnings
error: could not compile `opengamepadui-core` (lib); 34 warnings emitted

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name opengamepadui_core --edition=2021 core/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type cdylib --emit=dep-info,link -C opt-level=3 -C embed-bitcode=no --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values())&#x27; -C metadata=e2f8d91e4babf42b --out-dir /build/source/extensions/target/release/deps -C linker=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/cc -C strip=debuginfo -L dependency=/build/source/extensions/target/release/deps --extern byte_unit=/build/source/extensions/target/release/deps/libbyte_unit-d53d97b90c030dca.rlib --extern futures_util=/build/source/extensions/target/release/deps/libfutures_util-b1450bfe3cb41e6e.rlib --extern gamescope_x11_client=/build/source/extensions/target/release/deps/libgamescope_x11_client-542b6e4542a687bd.rlib --extern godot=/build/source/extensions/target/release/deps/libgodot-d9813fc6ad1461fb.rlib --extern inotify=/build/source/extensions/target/release/deps/libinotify-2fde397d8267445f.rlib --extern keyvalues_parser=/build/source/extensions/target/release/deps/libkeyvalues_parser-2936ed4d0845dece.rlib --extern log=/build/source/extensions/target/release/deps/liblog-94edd7682e53d176.rlib --extern nix=/build/source/extensions/target/release/deps/libnix-c93cb8a46da02a75.rlib --extern once_cell=/build/source/extensions/target/release/deps/libonce_cell-93c80507afbb8cd6.rlib --extern tokio=/build/source/extensions/target/release/deps/libtokio-d0798d169223fb75.rlib --extern zbus=/build/source/extensions/target/release/deps/libzbus-04aef8185e195de9.rlib --extern zvariant=/build/source/extensions/target/release/deps/libzvariant-46a036f2bdd21617.rlib -Cforce-frame-pointers=yes` (signal: 9, SIGKILL: kill)
make[1]: *** [Makefile:40: ../addons/core/bin/libopengamepadui-core.linux.template_release.x86_64.so] Error 101
make[1]: Leaving directory &#x27;/build/source/extensions&#x27;
make: *** [Makefile:164: addons/core/bin/libopengamepadui-core.linux.template_release.x86_64.so] Error 2</pre>

python312Packages.openusd
<pre>[3581/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/coordSysAPIAdapter.cpp.o
[3582/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/diskLightAdapter.cpp.o
[3583/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/distantLightAdapter.cpp.o
[3584/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/stageSceneIndex.cpp.o
[3585/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/cylinderLightAdapter.cpp.o
[3586/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/coordSysAdapter.cpp.o
[3587/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/fieldAdapter.cpp.o
[3588/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/basisCurvesAdapter.cpp.o
[3589/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/cubeAdapter.cpp.o
[3590/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/capsuleAdapter.cpp.o
[3591/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/domeLightAdapter.cpp.o
[3592/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/cameraAdapter.cpp.o
[3593/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourceAttribute.cpp.o
[3594/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/cylinderAdapter.cpp.o
[3595/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/geometryLightAdapter.cpp.o
[3596/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/geomModelAPIAdapter.cpp.o
[3597/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/domeLight_1Adapter.cpp.o
[3598/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/coneAdapter.cpp.o
[3599/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/gprimAdapter.cpp.o
ninja: build stopped: subcommand failed.</pre>

python313Packages.openusd
<pre>[3579/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/flattenedMaterialBindingsDataSourceProvider.cpp.o
[3580/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/indexProxy.cpp.o
[3581/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/coordSysAPIAdapter.cpp.o
[3582/4282] Building CXX object pxr/imaging/hdx/CMakeFiles/hdx.dir/taskController.cpp.o
[3583/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/diskLightAdapter.cpp.o
[3584/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/coordSysAdapter.cpp.o
[3585/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/distantLightAdapter.cpp.o
[3586/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/cylinderLightAdapter.cpp.o
[3587/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/domeLightAdapter.cpp.o
[3588/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/basisCurvesAdapter.cpp.o
[3589/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/cubeAdapter.cpp.o
[3590/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/fieldAdapter.cpp.o
[3591/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/cameraAdapter.cpp.o
[3592/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/capsuleAdapter.cpp.o
[3593/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/stageSceneIndex.cpp.o
[3594/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/coneAdapter.cpp.o
[3595/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/domeLight_1Adapter.cpp.o
[3596/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/cylinderAdapter.cpp.o
[3597/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/geometryLightAdapter.cpp.o
ninja: build stopped: subcommand failed.</pre>
