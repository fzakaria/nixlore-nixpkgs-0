From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vengi-tools: 0.1.0 -> 0.4.0
Date: Sat, 28 Feb 2026 18:45:19 +0000
Message-ID: <494363.c3977563664@nixpkgs.nixlore.dev>
In-Reply-To: <494363@nixpkgs.nixlore.dev>
References: <494363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494363#issuecomment-3977563664
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494363`
Commit: `3009da88b4ad0677b6f2efa3ffa9ed142708df09`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vengi-tools

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vengi-tools

---

Error logs: `x86_64-linux`

vengi-tools
<pre>[260/1157] Building CXX object src/modules/voxelutil/CMakeFiles/voxelutil.dir/VolumeSplitter.cpp.o
[261/1157] Linking CXX executable shadertool/vengi-shadertool
Warning: Unused direct dependencies:
        /nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libatomic.so.1
        /nix/store/wcwyw5kwldksvsv9dxzb7kl7xa01h0ml-lzfse-1.0/lib/liblzfse.so
        /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libdl.so.2
        /nix/store/ydm8kg9fsvxbpz35jjwmg0bvcfsfl07c-libjpeg-turbo-3.1.3/lib/libjpeg.so.62
        /nix/store/bm62iznvisqil197w8g9kmivra2fv7iv-libpng-apng-1.6.55/lib/libpng16.so.16
        /nix/store/vl8jkqpr0l3fac3cxiy4nwc5paiww1lv-zlib-1.3.1/lib/libz.so.1
        /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libpthread.so.0
[262/1157] Validate color
FAILED: [code=1] generated/shaders/render/ColorShader.h generated/shaders/render/ColorShader.cpp generated/shaders/render/ColorShaderConstants.h /build/source/build/generated/shaders/render/ColorShader.h /build/source/build/generated/shaders/render/ColorShader.cpp /build/source/build/generated/shaders/render/ColorShaderConstants.h
cd /build/source/build/src/modules/render &amp;&amp; /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/bin/cmake -E env APP_HOMEPATH=/build/source/build/src/modules/render/ LSAN_OPTIONS=exitcode=0 /build/source/build/shadertool/vengi-shadertool -I /build/source/src/modules/render/shaders --shader /build/source/src/modules/render/shaders/color --constantstemplate /build/source/src/tools/shadertool/ShaderConstantsTemplate.h.in --headertemplate /build/source/src/tools/shadertool/ShaderTemplate.h.in --sourcetemplate /build/source/src/tools/shadertool/ShaderTemplate.cpp.in --buffertemplate /build/source/src/tools/shadertool/UniformBufferTemplate.h.in --sourcedir /build/source/build/generated/shaders/render/
Segmentation fault
[263/1157] Building CXX object src/modules/scenegraph/CMakeFiles/scenegraph.dir/FrameTransform.cpp.o
[264/1157] Building CXX object src/modules/scenegraph/CMakeFiles/scenegraph.dir/FrameTransformCache.cpp.o
[265/1157] Building CXX object src/modules/scenegraph/CMakeFiles/scenegraph.dir/CoordinateSystemUtil.cpp.o
[266/1157] Building CXX object src/modules/voxelutil/CMakeFiles/voxelutil.dir/VoxelUtil.cpp.o
[267/1157] Building CXX object src/modules/voxelfont/CMakeFiles/voxelfont.dir/cmake_pch.hxx.gch
ninja: build stopped: subcommand failed.</pre>

---

Error logs: `aarch64-linux`

vengi-tools
<pre>[355/1157] Building CXX object src/modules/voxelformat/CMakeFiles/voxelformat.dir/private/magicavoxel/XRawFormat.cpp.o
[356/1157] Building CXX object src/modules/voxelformat/CMakeFiles/voxelformat.dir/private/goxel/GoxFormat.cpp.o
[357/1157] Building CXX object src/modules/voxelformat/CMakeFiles/voxelformat.dir/private/animatoon/AnimaToonFormat.cpp.o
[358/1157] Building CXX object src/modules/voxelformat/CMakeFiles/voxelformat.dir/private/benvoxel/BenJson.cpp.o
[359/1157] Building CXX object contrib/libs/yocto/CMakeFiles/yocto.dir/Unity/unity_0_cxx.cxx.o
In file included from /build/source/contrib/libs/yocto/yocto_geometry.h:43,
                 from /build/source/contrib/libs/yocto/yocto_bvh.h:45,
                 from /build/source/contrib/libs/yocto/yocto_bvh.cpp:33,
                 from /build/source/build/contrib/libs/yocto/CMakeFiles/yocto.dir/Unity/unity_0_cxx.cxx:4:
/build/source/contrib/libs/yocto/yocto_math.h: In function &#x27;std::pair&lt;yocto::vec3f, float&gt; yocto::rotation_axisangle(const vec4f&amp;)&#x27;:
/build/source/contrib/libs/yocto/yocto_math.h:2391:63: note: parameter passing for argument of type &#x27;std::pair&lt;yocto::vec3f, float&gt;&#x27; when C++17 is enabled changed to match C++14 in GCC 10.1
 2391 | inline pair&lt;vec3f, float&gt; rotation_axisangle(const vec4f&amp; quat) {
      |                                                               ^
/build/source/contrib/libs/yocto/yocto_math.h: In function &#x27;std::pair&lt;yocto::vec2f, float&gt; yocto::camera_imview(const vec2f&amp;, float, const vec2i&amp;, const vec2i&amp;, bool)&#x27;:
/build/source/contrib/libs/yocto/yocto_math.h:2423:64: note: parameter passing for argument of type &#x27;std::pair&lt;yocto::vec2f, float&gt;&#x27; when C++17 is enabled changed to match C++14 in GCC 10.1
 2423 |     const vec2i&amp; imsize, const vec2i&amp; winsize, bool zoom_to_fit) {
      |                                                                ^
[360/1157] Building CXX object src/modules/voxelformat/CMakeFiles/voxelformat.dir/private/cubzh/CubzhFormat.cpp.o
[361/1157] Building CXX object src/modules/voxelformat/CMakeFiles/voxelformat.dir/private/kenshape/KenShapeFormat.cpp.o
ninja: build stopped: subcommand failed.</pre>
