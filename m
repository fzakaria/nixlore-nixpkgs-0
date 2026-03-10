From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.105.4 -> 1.111
Date: Tue, 10 Mar 2026 19:52:00 +0000
Message-ID: <481237.c4034038743@nixpkgs.nixlore.dev>
In-Reply-To: <481237@nixpkgs.nixlore.dev>
References: <481237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481237#issuecomment-4034038743
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481237`
Commit: [`d7814ba249c6165e0e860201daa54244612b5502`](https://github.com/NixOS/nixpkgs/commit/d7814ba249c6165e0e860201daa54244612b5502) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7814ba249c6165e0e860201daa54244612b5502..pull/481237/head))
Merge: [`0bbc0f2d5a465baf824a932975e1a0fa99b71e4b`](https://github.com/NixOS/nixpkgs/commit/0bbc0f2d5a465baf824a932975e1a0fa99b71e4b)

Logs: https://github.com/FlameFlag/nixpkgs-review-gha/actions/runs/22920942575

---
### `x86_64-linux`

  :x: 1 package failed to build:

- koboldcpp

---

Error logs: `x86_64-linux`

koboldcpp
<pre>ggml/src/ggml-vulkan/ggml-vulkan.cpp:4673:104: error: &#x27;conv2d_dw_whcn_f16_f32_len&#x27; was not declared in this scope
 4673 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_whcn_f16_f32, &quot;conv2d_dw_whcn_f16_f32&quot;, conv2d_dw_whcn_f16_f32_len, conv2d_dw_whcn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4673:132: error: &#x27;conv2d_dw_whcn_f16_f32_data&#x27; was not declared in this scope
 4673 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_whcn_f16_f32, &quot;conv2d_dw_whcn_f16_f32&quot;, conv2d_dw_whcn_f16_f32_len, conv2d_dw_whcn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4674:104: error: &#x27;conv2d_dw_cwhn_f16_f32_len&#x27; was not declared in this scope
 4674 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f16_f32, &quot;conv2d_dw_cwhn_f16_f32&quot;, conv2d_dw_cwhn_f16_f32_len, conv2d_dw_cwhn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4674:132: error: &#x27;conv2d_dw_cwhn_f16_f32_data&#x27; was not declared in this scope
 4674 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f16_f32, &quot;conv2d_dw_cwhn_f16_f32&quot;, conv2d_dw_cwhn_f16_f32_len, conv2d_dw_cwhn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4678:121: error: &#x27;topk_moe_f32_len&#x27; was not declared in this scope; did you mean &#x27;topk_moe_mode&#x27;?
 4678 |             ggml_vk_create_pipeline2(device, device-&gt;pipeline_topk_moe[i][use_push], &quot;topk_moe_f32_&quot;+std::to_string(i), topk_moe_f32_len, topk_moe_f32_data, &quot;main&quot;, 4, sizeof(vk_op_topk_moe_push_constants), {1, 1, 1}, {device-&gt;subgroup_size, 1u&lt;&lt;i, use_push}, 1, true, true, device-&gt;subgroup_size);
      |                                                                                                                         ^~~~~~~~~~~~~~~~
      |                                                                                                                         topk_moe_mode
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4678:139: error: &#x27;topk_moe_f32_data&#x27; was not declared in this scope
 4678 |             ggml_vk_create_pipeline2(device, device-&gt;pipeline_topk_moe[i][use_push], &quot;topk_moe_f32_&quot;+std::to_string(i), topk_moe_f32_len, topk_moe_f32_data, &quot;main&quot;, 4, sizeof(vk_op_topk_moe_push_constants), {1, 1, 1}, {device-&gt;subgroup_size, 1u&lt;&lt;i, use_push}, 1, true, true, device-&gt;subgroup_size);
      |                                                                                                                                           ^~~~~~~~~~~~~~~~~
make: *** [Makefile:654: ggml-vulkan.o] Error 1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- koboldcpp

---

Error logs: `aarch64-linux`

koboldcpp
<pre>ggml/src/ggml-vulkan/ggml-vulkan.cpp:4673:104: error: &#x27;conv2d_dw_whcn_f16_f32_len&#x27; was not declared in this scope
 4673 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_whcn_f16_f32, &quot;conv2d_dw_whcn_f16_f32&quot;, conv2d_dw_whcn_f16_f32_len, conv2d_dw_whcn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4673:132: error: &#x27;conv2d_dw_whcn_f16_f32_data&#x27; was not declared in this scope
 4673 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_whcn_f16_f32, &quot;conv2d_dw_whcn_f16_f32&quot;, conv2d_dw_whcn_f16_f32_len, conv2d_dw_whcn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4674:104: error: &#x27;conv2d_dw_cwhn_f16_f32_len&#x27; was not declared in this scope
 4674 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f16_f32, &quot;conv2d_dw_cwhn_f16_f32&quot;, conv2d_dw_cwhn_f16_f32_len, conv2d_dw_cwhn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4674:132: error: &#x27;conv2d_dw_cwhn_f16_f32_data&#x27; was not declared in this scope
 4674 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f16_f32, &quot;conv2d_dw_cwhn_f16_f32&quot;, conv2d_dw_cwhn_f16_f32_len, conv2d_dw_cwhn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4678:121: error: &#x27;topk_moe_f32_len&#x27; was not declared in this scope; did you mean &#x27;topk_moe_mode&#x27;?
 4678 |             ggml_vk_create_pipeline2(device, device-&gt;pipeline_topk_moe[i][use_push], &quot;topk_moe_f32_&quot;+std::to_string(i), topk_moe_f32_len, topk_moe_f32_data, &quot;main&quot;, 4, sizeof(vk_op_topk_moe_push_constants), {1, 1, 1}, {device-&gt;subgroup_size, 1u&lt;&lt;i, use_push}, 1, true, true, device-&gt;subgroup_size);
      |                                                                                                                         ^~~~~~~~~~~~~~~~
      |                                                                                                                         topk_moe_mode
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4678:139: error: &#x27;topk_moe_f32_data&#x27; was not declared in this scope
 4678 |             ggml_vk_create_pipeline2(device, device-&gt;pipeline_topk_moe[i][use_push], &quot;topk_moe_f32_&quot;+std::to_string(i), topk_moe_f32_len, topk_moe_f32_data, &quot;main&quot;, 4, sizeof(vk_op_topk_moe_push_constants), {1, 1, 1}, {device-&gt;subgroup_size, 1u&lt;&lt;i, use_push}, 1, true, true, device-&gt;subgroup_size);
      |                                                                                                                                           ^~~~~~~~~~~~~~~~~
make: *** [Makefile:654: ggml-vulkan.o] Error 1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- koboldcpp
