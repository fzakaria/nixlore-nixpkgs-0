From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] openimageio: 3.1.12.0 -> 3.1.13.1
Date: Tue, 19 May 2026 13:22:29 +0000
Message-ID: <521871.c4488173320@nixpkgs.nixlore.dev>
In-Reply-To: <521871@nixpkgs.nixlore.dev>
References: <521871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521871#issuecomment-4488173320
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521871`
Commit: `4e52ef6480b09cd0711a53ec9d1ba3ff9219ecf9`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- blender
- blender-hip
- blendfarm
- python312Packages.openusd
- python313Packages.openusd

  :white_check_mark: 65 packages built:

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
- godotPackages_4_6.export-template
- godotPackages_4_6.export-template-mono
- godotPackages_4_6.export-template-mono.debug
- godotPackages_4_6.export-template.debug
- godot_4_6 (godotPackages_4_6.godot)
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- godot_4_6-mono.debug (godotPackages_4_6.godot-mono.debug)
- godot_4_6-mono.man (godotPackages_4_6.godot-mono.man)
- godot_4_6.debug (godotPackages_4_6.godot.debug)
- godot_4_6.man (godotPackages_4_6.godot.man)
- gpupad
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
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.f3d
- python313Packages.f3d.man

---
### `aarch64-darwin`

  :white_check_mark: 17 packages built:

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
- python312Packages.f3d
- python312Packages.materialx
- python312Packages.openusd
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.f3d
- python313Packages.openusd

---

Error logs: `x86_64-linux`

python312Packages.openusd
<pre>      |                                           ^~~~~~~~~~~~~~~
In file included from /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/algorithm:61,
                 from /build/source/pxr/usd/sdf/timeCode.h:15,
                 from /build/source/pxr/usd/usd/timeCode.h:12,
                 from /build/source/pxr/usd/usd/common.h:19:
In function ‘void std::__final_insertion_sort(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = double*; _Compare = __gnu_cxx::__ops::_Iter_less_iter]’,
    inlined from ‘void std::__final_insertion_sort(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = double*; _Compare = __gnu_cxx::__ops::_Iter_less_iter]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1812:5,
    inlined from ‘void std::__sort(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = double*; _Compare = __gnu_cxx::__ops::_Iter_less_iter]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1908:31,
    inlined from ‘void std::sort(_RAIter, _RAIter) [with _RAIter = double*]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:4772:18,
    inlined from ‘bool pxrInternal_v0_25_5__pxrReserved__::Usd_Clip::GetBracketingTimeSamplesForPath(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, ExternalTime, ExternalTime*, ExternalTime*) const’ at /build/source/pxr/usd/usd/clip.cpp:430:14:
/nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1817:32: warning: array subscript 16 is outside array bounds of ‘std::array&lt;double, 5&gt; [1]’ [-Warray-bounds=]
 1817 |           std::__insertion_sort(__first, __first + int(_S_threshold), __comp);
      |           ~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/pxr/usd/usd/clip.cpp: In member function ‘bool pxrInternal_v0_25_5__pxrReserved__::Usd_Clip::GetBracketingTimeSamplesForPath(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, ExternalTime, ExternalTime*, ExternalTime*) const’:
/build/source/pxr/usd/usd/clip.cpp:388:43: note: at offset 128 into object ‘bracketingTimes’ of size 40
  388 |     std::array&lt;Usd_Clip::ExternalTime, 5&gt; bracketingTimes = { 0.0 };
      |                                           ^~~~~~~~~~~~~~~
[2922/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/interpolators.cpp.o
[2923/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/crateFile.cpp.o
ninja: build stopped: subcommand failed.</pre>

python313Packages.openusd
<pre>[3606/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/materialBindingsResolvingSceneIndex.cpp.o
[3607/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/niPrototypePropagatingSceneIndex.cpp.o
[3608/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/materialBindingAPIAdapter.cpp.o
[3609/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/gprimAdapter.cpp.o
[3610/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/piPrototypePropagatingSceneIndex.cpp.o
[3611/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/lightAdapter.cpp.o
[3612/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/lightAPIAdapter.cpp.o
[3613/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/lightFilterAdapter.cpp.o
[3614/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/pluginLightAdapter.cpp.o
[3615/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/nurbsPatchAdapter.cpp.o
[3616/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/planeAdapter.cpp.o
[3617/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/materialAdapter.cpp.o
[3618/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/nurbsCurvesAdapter.cpp.o
[3619/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/pluginLightFilterAdapter.cpp.o
[3620/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/portalLightAdapter.cpp.o
[3621/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/meshAdapter.cpp.o
[3622/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/pointsAdapter.cpp.o
[3623/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/pointInstancerAdapter.cpp.o
[3624/4282] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/instanceAdapter.cpp.o
ninja: build stopped: subcommand failed.</pre>
