From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vengi-tools: 0.1.0 -> 0.4.0
Date: Tue, 03 Mar 2026 11:39:24 +0000
Message-ID: <494363.c3990451240@nixpkgs.nixlore.dev>
In-Reply-To: <494363@nixpkgs.nixlore.dev>
References: <494363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494363#issuecomment-3990451240
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494363`
Commit: [`3009da88b4ad0677b6f2efa3ffa9ed142708df09`](https://github.com/NixOS/nixpkgs/commit/3009da88b4ad0677b6f2efa3ffa9ed142708df09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3009da88b4ad0677b6f2efa3ffa9ed142708df09..pull/494363/head))
Merge: [`c528b663593c2f8e78f3ab18dbacd4d129e2851a`](https://github.com/NixOS/nixpkgs/commit/c528b663593c2f8e78f3ab18dbacd4d129e2851a)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/22621196752

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vengi-tools

---

Error logs: `x86_64-linux`

vengi-tools
<pre>Warning: Unused direct dependencies:
	/nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libatomic.so.1
	/nix/store/wcwyw5kwldksvsv9dxzb7kl7xa01h0ml-lzfse-1.0/lib/liblzfse.so
	/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libdl.so.2
	/nix/store/ydm8kg9fsvxbpz35jjwmg0bvcfsfl07c-libjpeg-turbo-3.1.3/lib/libjpeg.so.62
	/nix/store/bm62iznvisqil197w8g9kmivra2fv7iv-libpng-apng-1.6.55/lib/libpng16.so.16
	/nix/store/vl8jkqpr0l3fac3cxiy4nwc5paiww1lv-zlib-1.3.1/lib/libz.so.1
	/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libpthread.so.0
[256/1157] Building CXX object contrib/libs/tinyxml2/CMakeFiles/tinyxml2.dir/tinyxml2.cpp.o
[257/1157] Validate color
FAILED: [code=1] generated/shaders/render/ColorShader.h generated/shaders/render/ColorShader.cpp generated/shaders/render/ColorShaderConstants.h /build/source/build/generated/shaders/render/ColorShader.h /build/source/build/generated/shaders/render/ColorShader.cpp /build/source/build/generated/shaders/render/ColorShaderConstants.h
cd /build/source/build/src/modules/render &amp;&amp; /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/bin/cmake -E env APP_HOMEPATH=/build/source/build/src/modules/render/ LSAN_OPTIONS=exitcode=0 /build/source/build/shadertool/vengi-shadertool -I /build/source/src/modules/render/shaders --shader /build/source/src/modules/render/shaders/color --constantstemplate /build/source/src/tools/shadertool/ShaderConstantsTemplate.h.in --headertemplate /build/source/src/tools/shadertool/ShaderTemplate.h.in --sourcetemplate /build/source/src/tools/shadertool/ShaderTemplate.cpp.in --buffertemplate /build/source/src/tools/shadertool/UniformBufferTemplate.h.in --sourcedir /build/source/build/generated/shaders/render/
Segmentation fault
[258/1157] Validate combine2
FAILED: [code=1] generated/shaders/render/Combine2Shader.h generated/shaders/render/Combine2Shader.cpp generated/shaders/render/Combine2ShaderConstants.h /build/source/build/generated/shaders/render/Combine2Shader.h /build/source/build/generated/shaders/render/Combine2Shader.cpp /build/source/build/generated/shaders/render/Combine2ShaderConstants.h
cd /build/source/build/src/modules/render &amp;&amp; /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/bin/cmake -E env APP_HOMEPATH=/build/source/build/src/modules/render/ LSAN_OPTIONS=exitcode=0 /build/source/build/shadertool/vengi-shadertool -I /build/source/src/modules/render/shaders --shader /build/source/src/modules/render/shaders/combine2 --constantstemplate /build/source/src/tools/shadertool/ShaderConstantsTemplate.h.in --headertemplate /build/source/src/tools/shadertool/ShaderTemplate.h.in --sourcetemplate /build/source/src/tools/shadertool/ShaderTemplate.cpp.in --buffertemplate /build/source/src/tools/shadertool/UniformBufferTemplate.h.in --sourcedir /build/source/build/generated/shaders/render/
Segmentation fault
[259/1157] Building CXX object src/modules/voxelutil/CMakeFiles/voxelutil.dir/VoxelUtil.cpp.o
[260/1157] Building CXX object src/modules/scenegraph/CMakeFiles/scenegraph.dir/cmake_pch.hxx.gch
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vengi-tools

---

Error logs: `aarch64-linux`

vengi-tools
<pre>	/nix/store/v6hp6l36rw7baa877hfq8rm7pk7p1kka-libjpeg-turbo-3.1.3/lib/libjpeg.so.62
	/nix/store/7yk3aw9lfhm14vlqlhlm06bnl1dwy016-libpng-apng-1.6.55/lib/libpng16.so.16
	/nix/store/wv20ws4j6hcxkvsja8y675v99ljrj9sg-zlib-1.3.1/lib/libz.so.1
	/nix/store/99al6q9wd3jg1qs43fvmllx7vakazm8x-glibc-2.42-51/lib/libpthread.so.0
[258/1157] Building CXX object src/modules/voxelutil/CMakeFiles/voxelutil.dir/VoxelUtil.cpp.o
[259/1157] Building CXX object src/modules/commonlua/CMakeFiles/commonlua.dir/cmake_pch.hxx.gch
[260/1157] Validate color
FAILED: [code=1] generated/shaders/render/ColorShader.h generated/shaders/render/ColorShader.cpp generated/shaders/render/ColorShaderConstants.h /build/source/build/generated/shaders/render/ColorShader.h /build/source/build/generated/shaders/render/ColorShader.cpp /build/source/build/generated/shaders/render/ColorShaderConstants.h
cd /build/source/build/src/modules/render &amp;&amp; /nix/store/jzkw4x0b77fv2il53vpp6fylc09a6p75-cmake-4.1.2/bin/cmake -E env APP_HOMEPATH=/build/source/build/src/modules/render/ LSAN_OPTIONS=exitcode=0 /build/source/build/shadertool/vengi-shadertool -I /build/source/src/modules/render/shaders --shader /build/source/src/modules/render/shaders/color --constantstemplate /build/source/src/tools/shadertool/ShaderConstantsTemplate.h.in --headertemplate /build/source/src/tools/shadertool/ShaderTemplate.h.in --sourcetemplate /build/source/src/tools/shadertool/ShaderTemplate.cpp.in --buffertemplate /build/source/src/tools/shadertool/UniformBufferTemplate.h.in --sourcedir /build/source/build/generated/shaders/render/
Segmentation fault
[261/1157] Validate combine2
FAILED: [code=1] generated/shaders/render/Combine2Shader.h generated/shaders/render/Combine2Shader.cpp generated/shaders/render/Combine2ShaderConstants.h /build/source/build/generated/shaders/render/Combine2Shader.h /build/source/build/generated/shaders/render/Combine2Shader.cpp /build/source/build/generated/shaders/render/Combine2ShaderConstants.h
cd /build/source/build/src/modules/render &amp;&amp; /nix/store/jzkw4x0b77fv2il53vpp6fylc09a6p75-cmake-4.1.2/bin/cmake -E env APP_HOMEPATH=/build/source/build/src/modules/render/ LSAN_OPTIONS=exitcode=0 /build/source/build/shadertool/vengi-shadertool -I /build/source/src/modules/render/shaders --shader /build/source/src/modules/render/shaders/combine2 --constantstemplate /build/source/src/tools/shadertool/ShaderConstantsTemplate.h.in --headertemplate /build/source/src/tools/shadertool/ShaderTemplate.h.in --sourcetemplate /build/source/src/tools/shadertool/ShaderTemplate.cpp.in --buffertemplate /build/source/src/tools/shadertool/UniformBufferTemplate.h.in --sourcedir /build/source/build/generated/shaders/render/
Segmentation fault
[262/1157] Validate convolution
FAILED: [code=1] generated/shaders/render/ConvolutionShader.h generated/shaders/render/ConvolutionShader.cpp generated/shaders/render/ConvolutionShaderConstants.h /build/source/build/generated/shaders/render/ConvolutionShader.h /build/source/build/generated/shaders/render/ConvolutionShader.cpp /build/source/build/generated/shaders/render/ConvolutionShaderConstants.h
cd /build/source/build/src/modules/render &amp;&amp; /nix/store/jzkw4x0b77fv2il53vpp6fylc09a6p75-cmake-4.1.2/bin/cmake -E env APP_HOMEPATH=/build/source/build/src/modules/render/ LSAN_OPTIONS=exitcode=0 /build/source/build/shadertool/vengi-shadertool -I /build/source/src/modules/render/shaders --shader /build/source/src/modules/render/shaders/convolution --constantstemplate /build/source/src/tools/shadertool/ShaderConstantsTemplate.h.in --headertemplate /build/source/src/tools/shadertool/ShaderTemplate.h.in --sourcetemplate /build/source/src/tools/shadertool/ShaderTemplate.cpp.in --buffertemplate /build/source/src/tools/shadertool/UniformBufferTemplate.h.in --sourcedir /build/source/build/generated/shaders/render/
Segmentation fault
[263/1157] Building CXX object src/modules/noise/CMakeFiles/noise.dir/cmake_pch.hxx.gch
ninja: build stopped: subcommand failed.</pre>
