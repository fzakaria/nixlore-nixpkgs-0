From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] onnxruntime: add OpenVINO EP support
Date: Mon, 29 Jun 2026 19:43:55 +0000
Message-ID: <527714.c4836385186@nixpkgs.nixlore.dev>
In-Reply-To: <527714@nixpkgs.nixlore.dev>
References: <527714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527714#issuecomment-4836385186
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527714 --package immich-machine-learning --package onnxruntime --package python3Packages.ai-edge-litert --package openvino`
Commit: `389603ab8a4ef14b6a530d69d828b42f869b1279`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python3Packages.ai-edge-litert
- python3Packages.ai-edge-litert.dist (python3Packages.ai-edge-litert.dist.dist)

  :white_check_mark: 10 packages built:

- immich-machine-learning
- immich-machine-learning.dist (immich-machine-learning.dist.dist)
- onnxruntime
- onnxruntime.debug (onnxruntime.debug.debug, onnxruntime.debug.dev, onnxruntime.debug.dist)
- onnxruntime.dev (onnxruntime.dev.debug, onnxruntime.dev.dev, onnxruntime.dev.dist)
- onnxruntime.dist (onnxruntime.dist.debug, onnxruntime.dist.dev, onnxruntime.dist.dist)
- openvino
- openvino.dev (openvino.dev.dev, openvino.dev.lib, openvino.dev.python)
- openvino.lib (openvino.lib.dev, openvino.lib.lib, openvino.lib.python)
- openvino.python (openvino.python.dev, openvino.python.lib, openvino.python.python)

---

Error logs: `x86_64-linux`

python3Packages.ai-edge-litert
<pre>    libopenvino_tensorflow_lite_frontend.so.2620 -&gt; not found!
    libstdc++.so.6 -&gt; found: /nix/store/hngmi01i8wgi25a0byrxcn4ysz5j79mw-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/7nww4d4yl7jzf66qllvyn61xb21vp7ry-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/vkj9hg44nny78qw48fk2bfnvbnwy1r9p-python3.13-ai-edge-litert-2.1.5/lib/python3.13/site-packages/ai_edge_litert:/nix/store/hngmi01i8wgi25a0byrxcn4ysz5j79mw-gcc-15.2.0-lib/lib:/nix/store/7nww4d4yl7jzf66qllvyn61xb21vp7ry-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/vkj9hg44nny78qw48fk2bfnvbnwy1r9p-python3.13-ai-edge-litert-2.1.5/lib/python3.13/site-packages/ai_edge_litert/vendors/qualcomm/compiler/libLiteRtCompilerPlugin_Qualcomm.so
    libstdc++.so.6 -&gt; found: /nix/store/hngmi01i8wgi25a0byrxcn4ysz5j79mw-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/7nww4d4yl7jzf66qllvyn61xb21vp7ry-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/hngmi01i8wgi25a0byrxcn4ysz5j79mw-gcc-15.2.0-lib/lib:/nix/store/7nww4d4yl7jzf66qllvyn61xb21vp7ry-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/vkj9hg44nny78qw48fk2bfnvbnwy1r9p-python3.13-ai-edge-litert-2.1.5/lib/python3.13/site-packages/ai_edge_litert/vendors/samsung/compiler/libLiteRtCompilerPlugin_Samsung.so
    libLiteRt.so -&gt; found: /nix/store/vkj9hg44nny78qw48fk2bfnvbnwy1r9p-python3.13-ai-edge-litert-2.1.5/lib/python3.13/site-packages/ai_edge_litert
    libstdc++.so.6 -&gt; found: /nix/store/hngmi01i8wgi25a0byrxcn4ysz5j79mw-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/7nww4d4yl7jzf66qllvyn61xb21vp7ry-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/vkj9hg44nny78qw48fk2bfnvbnwy1r9p-python3.13-ai-edge-litert-2.1.5/lib/python3.13/site-packages/ai_edge_litert:/nix/store/hngmi01i8wgi25a0byrxcn4ysz5j79mw-gcc-15.2.0-lib/lib:/nix/store/7nww4d4yl7jzf66qllvyn61xb21vp7ry-gcc-15.2.0-libgcc/lib
auto-patchelf: 4 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libopenvino.so.2620 wanted by /nix/store/vkj9hg44nny78qw48fk2bfnvbnwy1r9p-python3.13-ai-edge-litert-2.1.5/lib/python3.13/site-packages/ai_edge_litert/vendors/intel_openvino/dispatch/libLiteRtDispatch_IntelOpenvino.so
error: auto-patchelf could not satisfy dependency libopenvino_tensorflow_lite_frontend.so.2620 wanted by /nix/store/vkj9hg44nny78qw48fk2bfnvbnwy1r9p-python3.13-ai-edge-litert-2.1.5/lib/python3.13/site-packages/ai_edge_litert/vendors/intel_openvino/dispatch/libLiteRtDispatch_IntelOpenvino.so
error: auto-patchelf could not satisfy dependency libopenvino.so.2620 wanted by /nix/store/vkj9hg44nny78qw48fk2bfnvbnwy1r9p-python3.13-ai-edge-litert-2.1.5/lib/python3.13/site-packages/ai_edge_litert/vendors/intel_openvino/compiler/libLiteRtCompilerPlugin_IntelOpenvino.so
error: auto-patchelf could not satisfy dependency libopenvino_tensorflow_lite_frontend.so.2620 wanted by /nix/store/vkj9hg44nny78qw48fk2bfnvbnwy1r9p-python3.13-ai-edge-litert-2.1.5/lib/python3.13/site-packages/ai_edge_litert/vendors/intel_openvino/compiler/libLiteRtCompilerPlugin_IntelOpenvino.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>
