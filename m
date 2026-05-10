From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: `aarch64-darwin` support
Date: Sun, 10 May 2026 22:45:46 +0000
Message-ID: <512119.c4416543263@nixpkgs.nixlore.dev>
In-Reply-To: <512119@nixpkgs.nixlore.dev>
References: <512119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512119#issuecomment-4416543263
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512119`
Commit: `ea534feb111bbad34324d555f8d907ced94fc21b`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- frigate
- openvino
- openvino.python
- python313Packages.openvino
- python314Packages.openvino

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- frigate
- openvino
- openvino.python
- python313Packages.openvino
- python314Packages.openvino

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- openvino
- openvino.python
- python313Packages.openvino
- python314Packages.openvino

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.openvino
- python314Packages.openvino

  :white_check_mark: 2 packages built:

- openvino
- openvino.python

---

Error logs: `x86_64-darwin`

openvino
<pre>[ 64%] Built target openvino_tensorflow_frontend
[ 64%] Building CXX object src/frontends/pytorch/src/CMakeFiles/openvino_pytorch_frontend.dir/op/scalar_tensor.cpp.o
cd /nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/pytorch/src &amp;&amp; /nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/clang++ -DENABLE_PROFILING_ITT -DENABLE_PROFILING_ITT_BASE -DIN_OV_COMPONENT -DOV_BUILD_POSTFIX=\&quot;\&quot; -DOV_NATIVE_PARENT_PROJECT_ROOT_DIR=\&quot;source\&quot; -DOV_THREAD=OV_THREAD_TBB_ADAPTIVE -Dopenvino_pytorch_frontend_EXPORTS -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/pytorch/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common/dev_api -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/core/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/inference/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/onnx/frontend/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/paddle/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_lite/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/pytorch/src -I/nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/pytorch/src -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/util/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/core/dev_api -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/transformations/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/low_precision_transformations/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/itt/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/shutdown/include -I/nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/ittapi/ittapi/src/ittnotify -I/nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/ittapi/ittapi/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common_translators/include -isystem /nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/xbyak -Wsuggest-override  -fsigned-char -ffunction-sections -fdata-sections -fdiagnostics-show-option -Wall -Wundef -Wmissing-declarations -O3 -DNDEBUG  -Wformat -Wformat-security -D_FORTIFY_SOURCE=2 -fstack-protector-all -ffile-prefix-map=/nix/var/nix/builds/nix-61265-3632004896/source/= -ffile-prefix-map=..//= -std=c++17 -arch x86_64 -isysroot /nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -Wno-missing-declarations -MD -MT src/frontends/pytorch/src/CMakeFiles/openvino_pytorch_frontend.dir/op/scalar_tensor.cpp.o -MF CMakeFiles/openvino_pytorch_frontend.dir/op/scalar_tensor.cpp.o.d -o CMakeFiles/openvino_pytorch_frontend.dir/op/scalar_tensor.cpp.o -c /nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/pytorch/src/op/scalar_tensor.cpp
make  -f src/frontends/tensorflow_lite/src/CMakeFiles/openvino_tensorflow_lite_frontend.dir/build.make src/frontends/tensorflow_lite/src/CMakeFiles/openvino_tensorflow_lite_frontend.dir/depend
make[2]: Entering directory &#x27;/nix/var/nix/builds/nix-61265-3632004896/source/build&#x27;
[ 65%] Running C++ flatbuffers compiler (flatbuffers::flatc) on src/frontends/tensorflow_lite/src/schema/schema.fbs
cd /nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/tensorflow_lite/src &amp;&amp; /nix/store/6d60fpkhar3kpczxp8dzdhc7lcixvi9b-flatbuffers-25.12.19/bin/flatc -c --gen-mutable -o /nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/tensorflow_lite/src /nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_lite/src/schema/schema.fbs
cd /nix/var/nix/builds/nix-61265-3632004896/source/build &amp;&amp; /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/bin/cmake -E cmake_depends &quot;Unix Makefiles&quot; /nix/var/nix/builds/nix-61265-3632004896/source /nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_lite/src /nix/var/nix/builds/nix-61265-3632004896/source/build /nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/tensorflow_lite/src /nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/tensorflow_lite/src/CMakeFiles/openvino_tensorflow_lite_frontend.dir/DependInfo.cmake &quot;--color=&quot;
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-61265-3632004896/source/build&#x27;
make  -f src/frontends/tensorflow_lite/src/CMakeFiles/openvino_tensorflow_lite_frontend.dir/build.make src/frontends/tensorflow_lite/src/CMakeFiles/openvino_tensorflow_lite_frontend.dir/build
make[2]: Entering directory &#x27;/nix/var/nix/builds/nix-61265-3632004896/source/build&#x27;
[ 65%] Building CXX object src/frontends/tensorflow_lite/src/CMakeFiles/openvino_tensorflow_lite_frontend.dir/decoder.cpp.o
cd /nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/tensorflow_lite/src &amp;&amp; /nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/clang++ -DENABLE_PROFILING_ITT -DENABLE_PROFILING_ITT_BASE -DIN_OV_COMPONENT -DOV_BUILD_POSTFIX=\&quot;\&quot; -DOV_NATIVE_PARENT_PROJECT_ROOT_DIR=\&quot;source\&quot; -DOV_THREAD=OV_THREAD_TBB_ADAPTIVE -Dopenvino_tensorflow_lite_frontend_EXPORTS -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_lite/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common/dev_api -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/core/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/inference/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/onnx/frontend/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/paddle/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/pytorch/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_lite/src -I/nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/tensorflow_lite/src -I/nix/var/nix/builds/nix-61265-3632004896/source/src/core/dev_api -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/transformations/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/low_precision_transformations/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/itt/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/util/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/shutdown/include -I/nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/ittapi/ittapi/src/ittnotify -I/nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/ittapi/ittapi/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_common/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common_translators/include -isystem /nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/xbyak -Wsuggest-override  -fsigned-char -ffunction-sections -fdata-sections -fdiagnostics-show-option -Wall -Wundef -Wmissing-declarations -O3 -DNDEBUG  -Wformat -Wformat-security -D_FORTIFY_SOURCE=2 -fstack-protector-all -ffile-prefix-map=/nix/var/nix/builds/nix-61265-3632004896/source/= -ffile-prefix-map=..//= -std=c++17 -arch x86_64 -isysroot /nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -Wno-missing-declarations -MD -MT src/frontends/tensorflow_lite/src/CMakeFiles/openvino_tensorflow_lite_frontend.dir/decoder.cpp.o -MF CMakeFiles/openvino_tensorflow_lite_frontend.dir/decoder.cpp.o.d -o CMakeFiles/openvino_tensorflow_lite_frontend.dir/decoder.cpp.o -c /nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_lite/src/decoder.cpp
[ 65%] Building CXX object src/frontends/pytorch/src/CMakeFiles/openvino_pytorch_frontend.dir/op/scaled_dot_product_attention.cpp.o
cd /nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/pytorch/src &amp;&amp; /nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/clang++ -DENABLE_PROFILING_ITT -DENABLE_PROFILING_ITT_BASE -DIN_OV_COMPONENT -DOV_BUILD_POSTFIX=\&quot;\&quot; -DOV_NATIVE_PARENT_PROJECT_ROOT_DIR=\&quot;source\&quot; -DOV_THREAD=OV_THREAD_TBB_ADAPTIVE -Dopenvino_pytorch_frontend_EXPORTS -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/pytorch/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common/dev_api -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/core/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/inference/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/onnx/frontend/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/paddle/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_lite/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/pytorch/src -I/nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/pytorch/src -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/util/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/core/dev_api -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/transformations/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/low_precision_transformations/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/itt/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/shutdown/include -I/nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/ittapi/ittapi/src/ittnotify -I/nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/ittapi/ittapi/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common_translators/include -isystem /nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/xbyak -Wsuggest-override  -fsigned-char -ffunction-sections -fdata-sections -fdiagnostics-show-option -Wall -Wundef -Wmissing-declarations -O3 -DNDEBUG  -Wformat -Wformat-security -D_FORTIFY_SOURCE=2 -fstack-protector-all -ffile-prefix-map=/nix/var/nix/builds/nix-61265-3632004896/source/= -ffile-prefix-map=..//= -std=c++17 -arch x86_64 -isysroot /nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -Wno-missing-declarations -MD -MT src/frontends/pytorch/src/CMakeFiles/openvino_pytorch_frontend.dir/op/scaled_dot_product_attention.cpp.o -MF CMakeFiles/openvino_pytorch_frontend.dir/op/scaled_dot_product_attention.cpp.o.d -o CMakeFiles/openvino_pytorch_frontend.dir/op/scaled_dot_product_attention.cpp.o -c /nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/pytorch/src/op/scaled_dot_product_attention.cpp
[ 65%] Building CXX object src/frontends/tensorflow_lite/src/CMakeFiles/openvino_tensorflow_lite_frontend.dir/decoder_flatbuffer.cpp.o
cd /nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/tensorflow_lite/src &amp;&amp; /nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/clang++ -DENABLE_PROFILING_ITT -DENABLE_PROFILING_ITT_BASE -DIN_OV_COMPONENT -DOV_BUILD_POSTFIX=\&quot;\&quot; -DOV_NATIVE_PARENT_PROJECT_ROOT_DIR=\&quot;source\&quot; -DOV_THREAD=OV_THREAD_TBB_ADAPTIVE -Dopenvino_tensorflow_lite_frontend_EXPORTS -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_lite/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common/dev_api -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/core/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/inference/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/onnx/frontend/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/paddle/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/pytorch/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_lite/src -I/nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/tensorflow_lite/src -I/nix/var/nix/builds/nix-61265-3632004896/source/src/core/dev_api -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/transformations/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/low_precision_transformations/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/itt/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/util/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/shutdown/include -I/nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/ittapi/ittapi/src/ittnotify -I/nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/ittapi/ittapi/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_common/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common_translators/include -isystem /nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/xbyak -Wsuggest-override  -fsigned-char -ffunction-sections -fdata-sections -fdiagnostics-show-option -Wall -Wundef -Wmissing-declarations -O3 -DNDEBUG  -Wformat -Wformat-security -D_FORTIFY_SOURCE=2 -fstack-protector-all -ffile-prefix-map=/nix/var/nix/builds/nix-61265-3632004896/source/= -ffile-prefix-map=..//= -std=c++17 -arch x86_64 -isysroot /nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -Wno-missing-declarations -MD -MT src/frontends/tensorflow_lite/src/CMakeFiles/openvino_tensorflow_lite_frontend.dir/decoder_flatbuffer.cpp.o -MF CMakeFiles/openvino_tensorflow_lite_frontend.dir/decoder_flatbuffer.cpp.o.d -o CMakeFiles/openvino_tensorflow_lite_frontend.dir/decoder_flatbuffer.cpp.o -c /nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_lite/src/decoder_flatbuffer.cpp
[ 65%] Building CXX object src/frontends/pytorch/src/CMakeFiles/openvino_pytorch_frontend.dir/op/scatter.cpp.o
cd /nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/pytorch/src &amp;&amp; /nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/clang++ -DENABLE_PROFILING_ITT -DENABLE_PROFILING_ITT_BASE -DIN_OV_COMPONENT -DOV_BUILD_POSTFIX=\&quot;\&quot; -DOV_NATIVE_PARENT_PROJECT_ROOT_DIR=\&quot;source\&quot; -DOV_THREAD=OV_THREAD_TBB_ADAPTIVE -Dopenvino_pytorch_frontend_EXPORTS -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/pytorch/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common/dev_api -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/core/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/inference/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/onnx/frontend/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/paddle/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/tensorflow_lite/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/pytorch/src -I/nix/var/nix/builds/nix-61265-3632004896/source/build/src/frontends/pytorch/src -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/util/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/core/dev_api -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/transformations/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/low_precision_transformations/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/itt/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/common/shutdown/include -I/nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/ittapi/ittapi/src/ittnotify -I/nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/ittapi/ittapi/include -I/nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/common_translators/include -isystem /nix/var/nix/builds/nix-61265-3632004896/source/thirdparty/xbyak -Wsuggest-override  -fsigned-char -ffunction-sections -fdata-sections -fdiagnostics-show-option -Wall -Wundef -Wmissing-declarations -O3 -DNDEBUG  -Wformat -Wformat-security -D_FORTIFY_SOURCE=2 -fstack-protector-all -ffile-prefix-map=/nix/var/nix/builds/nix-61265-3632004896/source/= -ffile-prefix-map=..//= -std=c++17 -arch x86_64 -isysroot /nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -Wno-missing-declarations -MD -MT src/frontends/pytorch/src/CMakeFiles/openvino_pytorch_frontend.dir/op/scatter.cpp.o -MF CMakeFiles/openvino_pytorch_frontend.dir/op/scatter.cpp.o.d -o CMakeFiles/openvino_pytorch_frontend.dir/op/scatter.cpp.o -c /nix/var/nix/builds/nix-61265-3632004896/source/src/frontends/pytorch/src/op/scatter.cpp
Connection to darwin-build-box.nix-community.org closed by remote host.</pre>

python314Packages.openvino
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/phywsk072yv19advw9bkvw3yh42z1fi1-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/__init__.py&quot;, line 21, in &lt;module&gt;
    from openvino._pyopenvino import AxisSet
ImportError: dlopen(/nix/store/phywsk072yv19advw9bkvw3yh42z1fi1-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/_pyopenvino.cpython-314-darwin.so, 0x0002): Library not loaded: @rpath/libopenvino.2610.dylib
  Referenced from: &lt;6900D90F-665A-3A60-8556-0355790DED47&gt; /nix/store/phywsk072yv19advw9bkvw3yh42z1fi1-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/_pyopenvino.cpython-314-darwin.so
  Reason: tried: &#x27;/nix/store/phywsk072yv19advw9bkvw3yh42z1fi1-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/../../runtime/lib/intel64/Release/libopenvino.2610.dylib&#x27; (no such file), &#x27;/nix/store/phywsk072yv19advw9bkvw3yh42z1fi1-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/../../runtime/3rdparty/tbb/lib/libopenvino.2610.dylib&#x27; (no such file), &#x27;/nix/store/phywsk072yv19advw9bkvw3yh42z1fi1-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/../../runtime/lib/intel64/Release/libopenvino.2610.dylib&#x27; (no such file), &#x27;/nix/store/phywsk072yv19advw9bkvw3yh42z1fi1-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/../../runtime/3rdparty/tbb/lib/libopenvino.2610.dylib&#x27; (no such file)</pre>

---

Error logs: `aarch64-darwin`

python313Packages.openvino
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/i6i14wvndq93jg0p9dhxznp8sr70s05n-python3.13-openvino-2026.1.0/lib/python3.13/site-packages/openvino/__init__.py&quot;, line 21, in &lt;module&gt;
    from openvino._pyopenvino import AxisSet
ImportError: dlopen(/nix/store/i6i14wvndq93jg0p9dhxznp8sr70s05n-python3.13-openvino-2026.1.0/lib/python3.13/site-packages/openvino/_pyopenvino.cpython-313-darwin.so, 0x0002): Library not loaded: @rpath/libopenvino.2610.dylib
  Referenced from: &lt;B0C85A68-E08F-3142-8E5C-FF92387070CE&gt; /nix/store/i6i14wvndq93jg0p9dhxznp8sr70s05n-python3.13-openvino-2026.1.0/lib/python3.13/site-packages/openvino/_pyopenvino.cpython-313-darwin.so
  Reason: tried: &#x27;/nix/store/i6i14wvndq93jg0p9dhxznp8sr70s05n-python3.13-openvino-2026.1.0/lib/python3.13/site-packages/openvino/../../runtime/lib/arm64/Release/libopenvino.2610.dylib&#x27; (no such file), &#x27;/nix/store/i6i14wvndq93jg0p9dhxznp8sr70s05n-python3.13-openvino-2026.1.0/lib/python3.13/site-packages/openvino/../../runtime/3rdparty/tbb/lib/libopenvino.2610.dylib&#x27; (no such file), &#x27;/nix/store/i6i14wvndq93jg0p9dhxznp8sr70s05n-python3.13-openvino-2026.1.0/lib/python3.13/site-packages/openvino/../../runtime/lib/arm64/Release/libopenvino.2610.dylib&#x27; (no such file), &#x27;/nix/store/i6i14wvndq93jg0p9dhxznp8sr70s05n-python3.13-openvino-2026.1.0/lib/python3.13/site-packages/openvino/../../runtime/3rdparty/tbb/lib/libopenvino.2610.dylib&#x27; (no such file)</pre>

python314Packages.openvino
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/cy61c21s3i976jmn4zmy8vb30i597nfi-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/__init__.py&quot;, line 21, in &lt;module&gt;
    from openvino._pyopenvino import AxisSet
ImportError: dlopen(/nix/store/cy61c21s3i976jmn4zmy8vb30i597nfi-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/_pyopenvino.cpython-314-darwin.so, 0x0002): Library not loaded: @rpath/libopenvino.2610.dylib
  Referenced from: &lt;7DE95CB3-6352-3366-8625-94CB20AEB0C2&gt; /nix/store/cy61c21s3i976jmn4zmy8vb30i597nfi-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/_pyopenvino.cpython-314-darwin.so
  Reason: tried: &#x27;/nix/store/cy61c21s3i976jmn4zmy8vb30i597nfi-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/../../runtime/lib/arm64/Release/libopenvino.2610.dylib&#x27; (no such file), &#x27;/nix/store/cy61c21s3i976jmn4zmy8vb30i597nfi-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/../../runtime/3rdparty/tbb/lib/libopenvino.2610.dylib&#x27; (no such file), &#x27;/nix/store/cy61c21s3i976jmn4zmy8vb30i597nfi-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/../../runtime/lib/arm64/Release/libopenvino.2610.dylib&#x27; (no such file), &#x27;/nix/store/cy61c21s3i976jmn4zmy8vb30i597nfi-python3.14-openvino-2026.1.0/lib/python3.14/site-packages/openvino/../../runtime/3rdparty/tbb/lib/libopenvino.2610.dylib&#x27; (no such file)</pre>
