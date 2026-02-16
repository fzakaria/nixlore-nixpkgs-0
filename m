From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Mon, 16 Feb 2026 20:03:08 +0000
Message-ID: <491124.c3910327297@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3910327297
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491124`
Commit: [`90ca35a06d361e27cac07d8562d9517e7bc4bea3`](https://github.com/NixOS/nixpkgs/commit/90ca35a06d361e27cac07d8562d9517e7bc4bea3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90ca35a06d361e27cac07d8562d9517e7bc4bea3..pull/491124/head))
Merge: [`bfa17e751ad1e18d17fc0a9cf88aeb5766e5c501`](https://github.com/NixOS/nixpkgs/commit/bfa17e751ad1e18d17fc0a9cf88aeb5766e5c501)

Logs: https://github.com/DuskyElf/nixpkgs-review-gha/actions/runs/22075697975

---
### `x86_64-linux`

  :x: 1 package failed to build:

- voxtype-vulkan

  :white_check_mark: 1 package built:

- voxtype (voxtype-cpu)

---

Error logs: `x86_64-linux`

voxtype-vulkan
<pre>        |                                                                                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~
        |                                                                                                          conv2d_f16_f32_data
  /build/source/target/x86_64-unknown-linux-gnu/release/build/whisper-rs-sys-4c8fa4213319674a/out/whisper.cpp/ggml/src/ggml-vulkan/ggml-vulkan.cpp:3244:71: error: &#x27;conv2d_f32_len&#x27; was not declared in this scope; did you mean &#x27;conv2d_f16_f32_len&#x27;?
   3244 |                 device, device-&gt;pipeline_conv2d_f32[s], &quot;conv2d_f32&quot;, conv2d_f32_len, conv2d_f32_data, &quot;main&quot;, 3,
        |                                                                       ^~~~~~~~~~~~~~
        |                                                                       conv2d_f16_f32_len
  /build/source/target/x86_64-unknown-linux-gnu/release/build/whisper-rs-sys-4c8fa4213319674a/out/whisper.cpp/ggml/src/ggml-vulkan/ggml-vulkan.cpp:3244:87: error: &#x27;conv2d_f32_data&#x27; was not declared in this scope; did you mean &#x27;conv2d_f16_f32_data&#x27;?
   3244 |                 device, device-&gt;pipeline_conv2d_f32[s], &quot;conv2d_f32&quot;, conv2d_f32_len, conv2d_f32_data, &quot;main&quot;, 3,
        |                                                                                       ^~~~~~~~~~~~~~~
        |                                                                                       conv2d_f16_f32_data
  make[2]: *** [ggml/src/ggml-vulkan/CMakeFiles/ggml-vulkan.dir/build.make:219: ggml/src/ggml-vulkan/CMakeFiles/ggml-vulkan.dir/ggml-vulkan.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:304: ggml/src/ggml-vulkan/CMakeFiles/ggml-vulkan.dir/all] Error 2
  make: *** [Makefile:139: all] Error 2

  thread &#x27;main&#x27; (2086) panicked at /build/voxtype-0.5.6-vendor/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 2

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- voxtype (voxtype-cpu)
- voxtype-vulkan

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
