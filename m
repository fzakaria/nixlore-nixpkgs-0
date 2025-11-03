From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.1.6.2 -> 3.1.7.0
Date: Mon, 03 Nov 2025 06:27:20 +0000
Message-ID: <457663.c3479074505@nixpkgs.nixlore.dev>
In-Reply-To: <457663@nixpkgs.nixlore.dev>
References: <457663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457663#issuecomment-3479074505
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

  :x: 3 packages failed to build:

- gpupad
- opengamepadui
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
- materialx (python313Packages.materialx)
- meshlab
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

-- Generating done (0.3s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

opengamepadui
<pre>   Compiling pest_derive v2.8.1
   Compiling keyvalues-parser v0.2.0
   Compiling zvariant_utils v3.2.0
   Compiling enumflags2 v0.7.12
   Compiling zvariant_derive v5.6.0
   Compiling inotify v0.11.0
   Compiling zvariant v5.6.0
   Compiling zbus_names v4.2.0
   Compiling zbus_macros v5.9.0
   Compiling zbus v5.9.0
   Compiling x11rb v0.13.1
   Compiling gamescope-x11-client v0.1.0 (https://github.com/ShadowBlip/gamescope-x11-client?branch=main#3cb6fdd5)
   Compiling godot v0.3.4
error: could not compile `godot-ffi` (lib)

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name godot_ffi --edition=2021 /build/cargo-deps-vendor/godot-ffi-0.3.4/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C embed-bitcode=no --cfg &#x27;feature=&quot;experimental-threads&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;api-4-1&quot;, &quot;api-4-1-1&quot;, &quot;api-4-1-2&quot;, &quot;api-4-1-3&quot;, &quot;api-4-1-4&quot;, &quot;api-4-2&quot;, &quot;api-4-2-1&quot;, &quot;api-4-2-2&quot;, &quot;api-4-3&quot;, &quot;api-4-4&quot;, &quot;api-custom&quot;, &quot;api-custom-json&quot;, &quot;codegen-lazy-fptrs&quot;, &quot;codegen-rustfmt&quot;, &quot;debug-log&quot;, &quot;experimental-godot-api&quot;, &quot;experimental-threads&quot;, &quot;experimental-wasm-nothreads&quot;))&#x27; -C metadata=1d8115ef147f5b0c -C extra-filename=-ea77bca5738756eb --out-dir /build/source/extensions/target/release/deps -C linker=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/cc -C strip=debuginfo -L dependency=/build/source/extensions/target/release/deps --extern libc=/build/source/extensions/target/release/deps/liblibc-f7a761fd0ce6942c.rmeta --cap-lints allow -Cforce-frame-pointers=yes --cfg &#x27;since_api=&quot;4.1&quot;&#x27; --cfg &#x27;since_api=&quot;4.2&quot;&#x27; --cfg &#x27;since_api=&quot;4.3&quot;&#x27; --cfg &#x27;since_api=&quot;4.4&quot;&#x27; --cfg &#x27;before_api=&quot;4.5&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.1.0&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.1.1&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.1.2&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.1.3&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.1.4&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.2.0&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.2.1&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.2.2&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.3.0&quot;&#x27; --cfg &#x27;since_patch_api=&quot;4.4.0&quot;&#x27; --cfg &#x27;since_patch_api=&quot;4.5.0&quot;&#x27; --check-cfg &#x27;cfg(published_docs, values(none()))&#x27; --check-cfg &#x27;cfg(since_api, values(&quot;4.1&quot;))&#x27; --check-cfg &#x27;cfg(before_api, values(&quot;4.1&quot;))&#x27; --check-cfg &#x27;cfg(since_api, values(&quot;4.2&quot;))&#x27; --check-cfg &#x27;cfg(before_api, values(&quot;4.2&quot;))&#x27; --check-cfg &#x27;cfg(since_api, values(&quot;4.3&quot;))&#x27; --check-cfg &#x27;cfg(before_api, values(&quot;4.3&quot;))&#x27; --check-cfg &#x27;cfg(since_api, values(&quot;4.4&quot;))&#x27; --check-cfg &#x27;cfg(before_api, values(&quot;4.4&quot;))&#x27; --check-cfg &#x27;cfg(since_api, values(&quot;4.5&quot;))&#x27; --check-cfg &#x27;cfg(before_api, values(&quot;4.5&quot;))&#x27; --check-cfg &#x27;cfg(wasm_nothreads, values(none()))&#x27;` (signal: 9, SIGKILL: kill)
make[1]: *** [Makefile:40: ../addons/core/bin/libopengamepadui-core.linux.template_release.x86_64.so] Error 101
make[1]: Leaving directory &#x27;/build/source/extensions&#x27;
make: *** [Makefile:164: addons/core/bin/libopengamepadui-core.linux.template_release.x86_64.so] Error 2</pre>

python313Packages.openusd
<pre>[3076/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/sceneGlobalsSchema.cpp.o
[3077/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/sceneIndex.cpp.o
[3078/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/rprim.cpp.o
[3079/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/retainedSceneIndex.cpp.o
[3080/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/sceneIndexObserver.cpp.o
[3081/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/sceneDelegate.cpp.o
[3082/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/selection.cpp.o
[3083/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/sceneIndexUtil.cpp.o
[3084/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/selectionsSchema.cpp.o
[3085/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/schema.cpp.o
[3086/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/selectionSchema.cpp.o
[3087/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/sortedIds.cpp.o
[3088/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/sceneIndexPluginRegistry.cpp.o
[3089/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/smoothNormals.cpp.o
[3090/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/rprimCollection.cpp.o
[3091/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/renderIndex.cpp.o
[3092/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/primvarSchema.cpp.o
[3093/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/sceneIndexAdapterSceneDelegate.cpp.o
[3094/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/retainedDataSource.cpp.o
ninja: build stopped: subcommand failed.</pre>
