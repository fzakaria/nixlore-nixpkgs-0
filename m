From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Sat, 28 Feb 2026 13:10:47 +0000
Message-ID: <491124.c3977148590@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3977148590
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491124`
Commit: [`e5a7a5bb422476ac559c207a8891b71d4d50a7b1`](https://github.com/NixOS/nixpkgs/commit/e5a7a5bb422476ac559c207a8891b71d4d50a7b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5a7a5bb422476ac559c207a8891b71d4d50a7b1..pull/491124/head))
Merge: [`4ecdca7f84a6565745536298b6c57c43dab92c30`](https://github.com/NixOS/nixpkgs/commit/4ecdca7f84a6565745536298b6c57c43dab92c30)

Logs: https://github.com/DuskyElf/nixpkgs-review-gha/actions/runs/22521092210

---
### `x86_64-linux`

  :x: 1 package failed to build:

- voxtype-vulkan

  :white_check_mark: 2 packages built:

- voxtype
- voxtype-onnx

---

Error logs: `x86_64-linux`

voxtype-vulkan
<pre>  /build/source/target/x86_64-unknown-linux-gnu/release/build/whisper-rs-sys-07b0fe82a6dfd5ac/out/whisper.cpp/ggml/src/ggml-vulkan/ggml-vulkan.cpp:3252:120: error: &#x27;conv2d_dw_whcn_f32_data&#x27; was not declared in this scope
   3252 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_whcn_f32, &quot;conv2d_dw_whcn_f32&quot;, conv2d_dw_whcn_f32_len, conv2d_dw_whcn_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
        |                                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~
  /build/source/target/x86_64-unknown-linux-gnu/release/build/whisper-rs-sys-07b0fe82a6dfd5ac/out/whisper.cpp/ggml/src/ggml-vulkan/ggml-vulkan.cpp:3253:96: error: &#x27;conv2d_dw_cwhn_f32_len&#x27; was not declared in this scope
   3253 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f32, &quot;conv2d_dw_cwhn_f32&quot;, conv2d_dw_cwhn_f32_len, conv2d_dw_cwhn_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
        |                                                                                                ^~~~~~~~~~~~~~~~~~~~~~
  /build/source/target/x86_64-unknown-linux-gnu/release/build/whisper-rs-sys-07b0fe82a6dfd5ac/out/whisper.cpp/ggml/src/ggml-vulkan/ggml-vulkan.cpp:3253:120: error: &#x27;conv2d_dw_cwhn_f32_data&#x27; was not declared in this scope
   3253 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f32, &quot;conv2d_dw_cwhn_f32&quot;, conv2d_dw_cwhn_f32_len, conv2d_dw_cwhn_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
        |                                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~
  make[2]: *** [ggml/src/ggml-vulkan/CMakeFiles/ggml-vulkan.dir/build.make:219: ggml/src/ggml-vulkan/CMakeFiles/ggml-vulkan.dir/ggml-vulkan.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:304: ggml/src/ggml-vulkan/CMakeFiles/ggml-vulkan.dir/all] Error 2
  make: *** [Makefile:139: all] Error 2

  thread &#x27;main&#x27; (2226) panicked at /build/voxtype-0.6.3-vendor/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 2

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- voxtype
- voxtype-onnx
- voxtype-vulkan

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
