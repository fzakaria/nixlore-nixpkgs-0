From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.105.4 -> 1.111
Date: Sun, 25 Jan 2026 00:22:35 +0000
Message-ID: <481237.c3795744819@nixpkgs.nixlore.dev>
In-Reply-To: <481237@nixpkgs.nixlore.dev>
References: <481237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481237#issuecomment-3795744819
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481237`
Commit: [`83ba06714876eded71cbb0d4719672f5037d8634`](https://github.com/NixOS/nixpkgs/commit/83ba06714876eded71cbb0d4719672f5037d8634) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83ba06714876eded71cbb0d4719672f5037d8634..pull/481237/head))
Merge: [`a7b79353cf64d9d166369063fc072af7bbdfe80e`](https://github.com/NixOS/nixpkgs/commit/a7b79353cf64d9d166369063fc072af7bbdfe80e)

Logs: https://github.com/FlameFlag/nixpkgs-review-gha/actions/runs/21323801250

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-linux`

  :x: 1 package failed to build:

- koboldcpp

---

Error logs: `aarch64-linux`

koboldcpp
<pre>      |                                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4463:96: error: &#x27;conv2d_dw_cwhn_f32_len&#x27; was not declared in this scope
 4463 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f32, &quot;conv2d_dw_cwhn_f32&quot;, conv2d_dw_cwhn_f32_len, conv2d_dw_cwhn_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                ^~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4463:120: error: &#x27;conv2d_dw_cwhn_f32_data&#x27; was not declared in this scope
 4463 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f32, &quot;conv2d_dw_cwhn_f32&quot;, conv2d_dw_cwhn_f32_len, conv2d_dw_cwhn_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4464:104: error: &#x27;conv2d_dw_whcn_f16_f32_len&#x27; was not declared in this scope
 4464 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_whcn_f16_f32, &quot;conv2d_dw_whcn_f16_f32&quot;, conv2d_dw_whcn_f16_f32_len, conv2d_dw_whcn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4464:132: error: &#x27;conv2d_dw_whcn_f16_f32_data&#x27; was not declared in this scope
 4464 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_whcn_f16_f32, &quot;conv2d_dw_whcn_f16_f32&quot;, conv2d_dw_whcn_f16_f32_len, conv2d_dw_whcn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4465:104: error: &#x27;conv2d_dw_cwhn_f16_f32_len&#x27; was not declared in this scope
 4465 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f16_f32, &quot;conv2d_dw_cwhn_f16_f32&quot;, conv2d_dw_cwhn_f16_f32_len, conv2d_dw_cwhn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4465:132: error: &#x27;conv2d_dw_cwhn_f16_f32_data&#x27; was not declared in this scope
 4465 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f16_f32, &quot;conv2d_dw_cwhn_f16_f32&quot;, conv2d_dw_cwhn_f16_f32_len, conv2d_dw_cwhn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
make: *** [Makefile:701: ggml-vulkan.o] Error 1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- koboldcpp
