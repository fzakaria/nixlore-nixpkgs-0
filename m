From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.1.7.0 -> 3.1.9.0
Date: Tue, 06 Jan 2026 07:58:58 +0000
Message-ID: <466776.c3713579075@nixpkgs.nixlore.dev>
In-Reply-To: <466776@nixpkgs.nixlore.dev>
References: <466776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466776#issuecomment-3713579075
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466776`
Commit: `7157b01d981f1a26aaa27be0d238caf75332a5fb`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- blender-hip

  :x: 13 packages failed to build:

- blender
- blendfarm
- exhibit
- f3d
- f3d.man
- opengamepadui
- openusd
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.openusd
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.openusd

  :white_check_mark: 47 packages built:

- arrow
- colmap
- colmapWithCuda
- embree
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
- meshlab
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- osl
- pixelorama
- python313Packages.pymeshlab
- python314Packages.materialx
- python314Packages.pymeshlab

---
### `aarch64-darwin`

  :white_check_mark: 18 packages built:

- colmap
- embree
- f3d
- materialx (python313Packages.materialx)
- meshlab
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- openusd
- osl
- python313Packages.f3d
- python313Packages.openusd
- python313Packages.pymeshlab
- python314Packages.f3d
- python314Packages.materialx
- python314Packages.openusd
- python314Packages.pymeshlab

---

Error logs: `x86_64-linux`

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
  process didn&#x27;t exit successfully: `rustc --crate-name godot_ffi --edition=2021 /build/cargo-deps-vendor/godot-ffi-0.3.4/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C embed-bitcode=no --cfg &#x27;feature=&quot;experimental-threads&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;api-4-1&quot;, &quot;api-4-1-1&quot;, &quot;api-4-1-2&quot;, &quot;api-4-1-3&quot;, &quot;api-4-1-4&quot;, &quot;api-4-2&quot;, &quot;api-4-2-1&quot;, &quot;api-4-2-2&quot;, &quot;api-4-3&quot;, &quot;api-4-4&quot;, &quot;api-custom&quot;, &quot;api-custom-json&quot;, &quot;codegen-lazy-fptrs&quot;, &quot;codegen-rustfmt&quot;, &quot;debug-log&quot;, &quot;experimental-godot-api&quot;, &quot;experimental-threads&quot;, &quot;experimental-wasm-nothreads&quot;))&#x27; -C metadata=a57e530e21c16b5b -C extra-filename=-036c19b3e40388f2 --out-dir /build/source/extensions/target/release/deps -C linker=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/cc -C strip=debuginfo -L dependency=/build/source/extensions/target/release/deps --extern libc=/build/source/extensions/target/release/deps/liblibc-18177cf7898bdbe8.rmeta --cap-lints allow -Cforce-frame-pointers=yes --cfg &#x27;since_api=&quot;4.1&quot;&#x27; --cfg &#x27;since_api=&quot;4.2&quot;&#x27; --cfg &#x27;since_api=&quot;4.3&quot;&#x27; --cfg &#x27;since_api=&quot;4.4&quot;&#x27; --cfg &#x27;before_api=&quot;4.5&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.1.0&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.1.1&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.1.2&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.1.3&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.1.4&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.2.0&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.2.1&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.2.2&quot;&#x27; --cfg &#x27;before_patch_api=&quot;4.3.0&quot;&#x27; --cfg &#x27;since_patch_api=&quot;4.4.0&quot;&#x27; --cfg &#x27;since_patch_api=&quot;4.5.0&quot;&#x27; --check-cfg &#x27;cfg(published_docs, values(none()))&#x27; --check-cfg &#x27;cfg(since_api, values(&quot;4.1&quot;))&#x27; --check-cfg &#x27;cfg(before_api, values(&quot;4.1&quot;))&#x27; --check-cfg &#x27;cfg(since_api, values(&quot;4.2&quot;))&#x27; --check-cfg &#x27;cfg(before_api, values(&quot;4.2&quot;))&#x27; --check-cfg &#x27;cfg(since_api, values(&quot;4.3&quot;))&#x27; --check-cfg &#x27;cfg(before_api, values(&quot;4.3&quot;))&#x27; --check-cfg &#x27;cfg(since_api, values(&quot;4.4&quot;))&#x27; --check-cfg &#x27;cfg(before_api, values(&quot;4.4&quot;))&#x27; --check-cfg &#x27;cfg(since_api, values(&quot;4.5&quot;))&#x27; --check-cfg &#x27;cfg(before_api, values(&quot;4.5&quot;))&#x27; --check-cfg &#x27;cfg(wasm_nothreads, values(none()))&#x27;` (signal: 9, SIGKILL: kill)
make[1]: *** [Makefile:40: ../addons/core/bin/libopengamepadui-core.linux.template_release.x86_64.so] Error 101
make[1]: Leaving directory &#x27;/build/source/extensions&#x27;
make: *** [Makefile:164: addons/core/bin/libopengamepadui-core.linux.template_release.x86_64.so] Error 2</pre>

openusd
<pre>[3525/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/samplerObjectRegistry.cpp.o
[3526/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/renderBuffer.cpp.o
[3527/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/shaderCode.cpp.o
[3528/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/renderPass.cpp.o
[3529/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/materialXFilter.cpp.o
[3530/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/smoothNormals.cpp.o
[3531/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/bufferUtils.cpp.o
[3532/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/points.cpp.o
[3533/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/light.cpp.o
[3534/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/renderPassShader.cpp.o
[3535/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/materialNetwork.cpp.o
[3536/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/renderPassState.cpp.o
[3537/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/basisCurves.cpp.o
[3538/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/material.cpp.o
[3539/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/mesh.cpp.o
[3540/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/primUtils.cpp.o
[3541/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/simpleLightingShader.cpp.o
[3542/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/renderDelegate.cpp.o
[3543/4361] Building CXX object pxr/imaging/hdSt/CMakeFiles/hdSt.dir/resourceRegistry.cpp.o
ninja: build stopped: subcommand failed.</pre>

python313Packages.openusd
<pre>                 from /build/source/pxr/usd/sdf/timeCode.h:15,
                 from /build/source/pxr/usd/usd/timeCode.h:12,
                 from /build/source/pxr/usd/usd/common.h:19:
In function ‘void std::__final_insertion_sort(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = double*; _Compare = __gnu_cxx::__ops::_Iter_less_iter]’,
    inlined from ‘void std::__final_insertion_sort(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = double*; _Compare = __gnu_cxx::__ops::_Iter_less_iter]’ at /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/stl_algo.h:1813:5,
    inlined from ‘void std::__sort(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = double*; _Compare = __gnu_cxx::__ops::_Iter_less_iter]’ at /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/stl_algo.h:1909:31,
    inlined from ‘void std::sort(_RAIter, _RAIter) [with _RAIter = double*]’ at /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/stl_algo.h:4841:18,
    inlined from ‘bool pxrInternal_v0_25_5__pxrReserved__::Usd_Clip::GetBracketingTimeSamplesForPath(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, ExternalTime, ExternalTime*, ExternalTime*) const’ at /build/source/pxr/usd/usd/clip.cpp:430:14:
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/stl_algo.h:1818:32: warning: array subscript 16 is outside array bounds of ‘std::array&lt;double, 5&gt; [1]’ [-Warray-bounds=]
 1818 |           std::__insertion_sort(__first, __first + int(_S_threshold), __comp);
      |           ~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/pxr/usd/usd/clip.cpp: In member function ‘bool pxrInternal_v0_25_5__pxrReserved__::Usd_Clip::GetBracketingTimeSamplesForPath(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, ExternalTime, ExternalTime*, ExternalTime*) const’:
/build/source/pxr/usd/usd/clip.cpp:388:43: note: at offset 128 into object ‘bracketingTimes’ of size 40
  388 |     std::array&lt;Usd_Clip::ExternalTime, 5&gt; bracketingTimes = { 0.0 };
      |                                           ^~~~~~~~~~~~~~~
[2924/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/collectionMembershipQuery.cpp.o
[2925/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/collectionPredicateLibrary.cpp.o
[2926/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/interpolators.cpp.o
[2927/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/crateFile.cpp.o
ninja: build stopped: subcommand failed.</pre>

python314Packages.openusd
<pre>                 from /build/source/pxr/usd/usd/common.h:19:
In function ‘void std::__final_insertion_sort(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = double*; _Compare = __gnu_cxx::__ops::_Iter_less_iter]’,
    inlined from ‘void std::__final_insertion_sort(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = double*; _Compare = __gnu_cxx::__ops::_Iter_less_iter]’ at /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/stl_algo.h:1813:5,
    inlined from ‘void std::__sort(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = double*; _Compare = __gnu_cxx::__ops::_Iter_less_iter]’ at /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/stl_algo.h:1909:31,
    inlined from ‘void std::sort(_RAIter, _RAIter) [with _RAIter = double*]’ at /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/stl_algo.h:4841:18,
    inlined from ‘bool pxrInternal_v0_25_5__pxrReserved__::Usd_Clip::GetBracketingTimeSamplesForPath(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, ExternalTime, ExternalTime*, ExternalTime*) const’ at /build/source/pxr/usd/usd/clip.cpp:430:14:
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/stl_algo.h:1818:32: warning: array subscript 16 is outside array bounds of ‘std::array&lt;double, 5&gt; [1]’ [-Warray-bounds=]
 1818 |           std::__insertion_sort(__first, __first + int(_S_threshold), __comp);
      |           ~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/pxr/usd/usd/clip.cpp: In member function ‘bool pxrInternal_v0_25_5__pxrReserved__::Usd_Clip::GetBracketingTimeSamplesForPath(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, ExternalTime, ExternalTime*, ExternalTime*) const’:
/build/source/pxr/usd/usd/clip.cpp:388:43: note: at offset 128 into object ‘bracketingTimes’ of size 40
  388 |     std::array&lt;Usd_Clip::ExternalTime, 5&gt; bracketingTimes = { 0.0 };
      |                                           ^~~~~~~~~~~~~~~
[2935/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/namespaceEditor.cpp.o
[2936/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/relationship.cpp.o
[2937/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/prim.cpp.o
[2938/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/flattenUtils.cpp.o
[2939/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/interpolators.cpp.o
[2940/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/crateFile.cpp.o
ninja: build stopped: subcommand failed.</pre>
