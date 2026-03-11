From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: 1.105.4 -> 1.110
Date: Wed, 11 Mar 2026 14:31:09 +0000
Message-ID: <498881.c4039634943@nixpkgs.nixlore.dev>
In-Reply-To: <498881@nixpkgs.nixlore.dev>
References: <498881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498881#issuecomment-4039634943
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498881`
Commit: [`25fc92caa41403b1ea5386d681999c6380e807ee`](https://github.com/NixOS/nixpkgs/commit/25fc92caa41403b1ea5386d681999c6380e807ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25fc92caa41403b1ea5386d681999c6380e807ee..pull/498881/head))
Merge: [`4496defed93edca55e312a66eb7fbe3dadf64b80`](https://github.com/NixOS/nixpkgs/commit/4496defed93edca55e312a66eb7fbe3dadf64b80)

Logs: https://github.com/FlameFlag/nixpkgs-review-gha/actions/runs/22957019632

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
<pre>      |                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4673:132: error: &#x27;conv2d_dw_whcn_f16_f32_data&#x27; was not declared in this scope
 4673 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_whcn_f16_f32, &quot;conv2d_dw_whcn_f16_f32&quot;, conv2d_dw_whcn_f16_f32_len, conv2d_dw_whcn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4674:104: error: &#x27;conv2d_dw_cwhn_f16_f32_len&#x27; was not declared in this scope; did you mean &#x27;contig_cpy_f16_f32_len&#x27;?
 4674 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f16_f32, &quot;conv2d_dw_cwhn_f16_f32&quot;, conv2d_dw_cwhn_f16_f32_len, conv2d_dw_cwhn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                                        contig_cpy_f16_f32_len
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4674:132: error: &#x27;conv2d_dw_cwhn_f16_f32_data&#x27; was not declared in this scope; did you mean &#x27;contig_cpy_f16_f32_data&#x27;?
 4674 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f16_f32, &quot;conv2d_dw_cwhn_f16_f32&quot;, conv2d_dw_cwhn_f16_f32_len, conv2d_dw_cwhn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                                                                    contig_cpy_f16_f32_data
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4678:121: error: &#x27;topk_moe_f32_len&#x27; was not declared in this scope
 4678 |             ggml_vk_create_pipeline2(device, device-&gt;pipeline_topk_moe[i][use_push], &quot;topk_moe_f32_&quot;+std::to_string(i), topk_moe_f32_len, topk_moe_f32_data, &quot;main&quot;, 4, sizeof(vk_op_topk_moe_push_constants), {1, 1, 1}, {device-&gt;subgroup_size, 1u&lt;&lt;i, use_push}, 1, true, true, device-&gt;subgroup_size);
      |                                                                                                                         ^~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4678:139: error: &#x27;topk_moe_f32_data&#x27; was not declared in this scope
 4678 |             ggml_vk_create_pipeline2(device, device-&gt;pipeline_topk_moe[i][use_push], &quot;topk_moe_f32_&quot;+std::to_string(i), topk_moe_f32_len, topk_moe_f32_data, &quot;main&quot;, 4, sizeof(vk_op_topk_moe_push_constants), {1, 1, 1}, {device-&gt;subgroup_size, 1u&lt;&lt;i, use_push}, 1, true, true, device-&gt;subgroup_size);
      |                                                                                                                                           ^~~~~~~~~~~~~~~~~
make: *** [Makefile:654: ggml-vulkan.o] Error 1
make: *** Waiting for unfinished jobs....</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- koboldcpp
