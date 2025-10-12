From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backward-cpp: fix build with cmake4
Date: Sun, 12 Oct 2025 23:36:42 +0000
Message-ID: <451478.c3395468525@nixpkgs.nixlore.dev>
In-Reply-To: <451478@nixpkgs.nixlore.dev>
References: <451478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451478#issuecomment-3395468525
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451478`
Commit: [`741a559517ec3da1ee60840a0f6f344f10a10d97`](https://github.com/NixOS/nixpkgs/commit/741a559517ec3da1ee60840a0f6f344f10a10d97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/741a559517ec3da1ee60840a0f6f344f10a10d97..pull/451478/head))
Merge: [`51bf5a6b73986ab3971ed88938a4709f1563b862`](https://github.com/NixOS/nixpkgs/commit/51bf5a6b73986ab3971ed88938a4709f1563b862)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18450786780

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vengi-tools

  :white_check_mark: 1 package built:

- backward-cpp

---

Error logs: `x86_64-linux`

vengi-tools
<pre>Warning: Unused direct dependencies:
	/nix/store/xp989kyfg52803fmkzbz5py35jphcpgd-gcc-14.3.0-lib/lib/libatomic.so.1
	/nix/store/jbqawimyghfscic46kwjjfhb7i05dzi6-lzfse-1.0/lib/liblzfse.so
	/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66/lib/libdl.so.2
	/nix/store/8pm15cppsc99va4csmp5cywk1mwsn7zl-libjpeg-turbo-3.1.2/lib/libjpeg.so.62
	/nix/store/zz7vx2a97vyi8r1ap6znzdkq5mr9bvrw-libpng-apng-1.6.50/lib/libpng16.so.16
	/nix/store/6qi8skh85ci2k9gvl27nnh3kiy32qnsz-zlib-1.3.1/lib/libz.so.1
	/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66/lib/libpthread.so.0
[232/984] Building CXX object src/modules/voxel/CMakeFiles/voxel.dir/VoxelNormalUtil.cpp.o
[233/984] Validate color
FAILED: [code=1] generated/shaders/render/ColorShader.h generated/shaders/render/ColorShader.cpp generated/shaders/render/ColorShaderConstants.h /build/source/build/generated/shaders/render/ColorShader.h /build/source/build/generated/shaders/render/ColorShader.cpp /build/source/build/generated/shaders/render/ColorShaderConstants.h
cd /build/source/build/src/modules/render &amp;&amp; /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/bin/cmake -E env APP_HOMEPATH=/build/source/build/src/modules/render/ LSAN_OPTIONS=exitcode=0 /build/source/build/shadertool/vengi-shadertool -I /build/source/src/modules/render/shaders --shader /build/source/src/modules/render/shaders/color --constantstemplate /build/source/src/tools/shadertool/ShaderConstantsTemplate.h.in --headertemplate /build/source/src/tools/shadertool/ShaderTemplate.h.in --sourcetemplate /build/source/src/tools/shadertool/ShaderTemplate.cpp.in --buffertemplate /build/source/src/tools/shadertool/UniformBufferTemplate.h.in --sourcedir /build/source/build/generated/shaders/render/
Segmentation fault
[234/984] Validate combine2
FAILED: [code=1] generated/shaders/render/Combine2Shader.h generated/shaders/render/Combine2Shader.cpp generated/shaders/render/Combine2ShaderConstants.h /build/source/build/generated/shaders/render/Combine2Shader.h /build/source/build/generated/shaders/render/Combine2Shader.cpp /build/source/build/generated/shaders/render/Combine2ShaderConstants.h
cd /build/source/build/src/modules/render &amp;&amp; /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/bin/cmake -E env APP_HOMEPATH=/build/source/build/src/modules/render/ LSAN_OPTIONS=exitcode=0 /build/source/build/shadertool/vengi-shadertool -I /build/source/src/modules/render/shaders --shader /build/source/src/modules/render/shaders/combine2 --constantstemplate /build/source/src/tools/shadertool/ShaderConstantsTemplate.h.in --headertemplate /build/source/src/tools/shadertool/ShaderTemplate.h.in --sourcetemplate /build/source/src/tools/shadertool/ShaderTemplate.cpp.in --buffertemplate /build/source/src/tools/shadertool/UniformBufferTemplate.h.in --sourcedir /build/source/build/generated/shaders/render/
Segmentation fault
[235/984] Building CXX object src/modules/voxelutil/CMakeFiles/voxelutil.dir/cmake_pch.hxx.gch
[236/984] Building CXX object src/modules/commonlua/CMakeFiles/commonlua.dir/cmake_pch.hxx.gch
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vengi-tools

  :white_check_mark: 1 package built:

- backward-cpp

---

Error logs: `aarch64-linux`

vengi-tools
<pre>[224/984] Building CXX object src/modules/voxel/CMakeFiles/voxel.dir/SurfaceExtractor.cpp.o
[225/984] Building CXX object src/modules/voxel/CMakeFiles/voxel.dir/MaterialColor.cpp.o
[226/984] Building CXX object src/modules/voxel/CMakeFiles/voxel.dir/Mesh.cpp.o
[227/984] Linking CXX executable shadertool/vengi-shadertool
Warning: Unused direct dependencies:
	/nix/store/4hdk218lw18xm1pic8ag0gssr8pjlmpv-gcc-14.3.0-lib/lib/libatomic.so.1
	/nix/store/5ds22qih49rz8gfvn3yrcccs6y2svcwi-lzfse-1.0/lib/liblzfse.so
	/nix/store/cnw00vg7w28qsn4jc6vxbwlignc35w4n-glibc-2.40-66/lib/libdl.so.2
	/nix/store/7y5mpkyp85dzvsxnss4wclgkx7lqksbf-libjpeg-turbo-3.1.2/lib/libjpeg.so.62
	/nix/store/iz0kb1x0by2sa89i2sf95ax0whx7gan7-libpng-apng-1.6.50/lib/libpng16.so.16
	/nix/store/h5gyhqv452n16izdh86s3rvdq1fcg2pb-zlib-1.3.1/lib/libz.so.1
	/nix/store/cnw00vg7w28qsn4jc6vxbwlignc35w4n-glibc-2.40-66/lib/libpthread.so.0
[228/984] Validate color
FAILED: [code=1] generated/shaders/render/ColorShader.h generated/shaders/render/ColorShader.cpp generated/shaders/render/ColorShaderConstants.h /build/source/build/generated/shaders/render/ColorShader.h /build/source/build/generated/shaders/render/ColorShader.cpp /build/source/build/generated/shaders/render/ColorShaderConstants.h
cd /build/source/build/src/modules/render &amp;&amp; /nix/store/h0hdccgw5r28sia1lwaya4hbx10sngqf-cmake-4.1.1/bin/cmake -E env APP_HOMEPATH=/build/source/build/src/modules/render/ LSAN_OPTIONS=exitcode=0 /build/source/build/shadertool/vengi-shadertool -I /build/source/src/modules/render/shaders --shader /build/source/src/modules/render/shaders/color --constantstemplate /build/source/src/tools/shadertool/ShaderConstantsTemplate.h.in --headertemplate /build/source/src/tools/shadertool/ShaderTemplate.h.in --sourcetemplate /build/source/src/tools/shadertool/ShaderTemplate.cpp.in --buffertemplate /build/source/src/tools/shadertool/UniformBufferTemplate.h.in --sourcedir /build/source/build/generated/shaders/render/
Segmentation fault
[229/984] Building CXX object src/modules/voxel/CMakeFiles/voxel.dir/Region.cpp.o
[230/984] Building CXX object src/modules/voxel/CMakeFiles/voxel.dir/RawVolume.cpp.o
[231/984] Building CXX object src/modules/voxel/CMakeFiles/voxel.dir/MeshState.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- backward-cpp
- vengi-tools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- backward-cpp
- vengi-tools
