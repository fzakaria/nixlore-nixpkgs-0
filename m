From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.110 -> 1.116.1
Date: Wed, 22 Apr 2026 11:04:08 +0000
Message-ID: <509458.c4295649691@nixpkgs.nixlore.dev>
In-Reply-To: <509458@nixpkgs.nixlore.dev>
References: <509458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509458#issuecomment-4295649691
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509458`
Commit: [`660f2e0fa5c4f5498faba21bbebb19ab8f9d24be`](https://github.com/NixOS/nixpkgs/commit/660f2e0fa5c4f5498faba21bbebb19ab8f9d24be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/660f2e0fa5c4f5498faba21bbebb19ab8f9d24be..pull/509458/head))
Merge: [`502b7a9426647e8581e60dc67c2306a366f30edc`](https://github.com/NixOS/nixpkgs/commit/502b7a9426647e8581e60dc67c2306a366f30edc)

Logs: https://github.com/FlameFlag/nixpkgs-review-gha/actions/runs/24774326988

---
### `x86_64-linux`

  :x: 1 package failed to build:

- koboldcpp

---

Error logs: `x86_64-linux`

koboldcpp
<pre> 4867 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_whcn_f16_f32, &quot;conv2d_dw_whcn_f16_f32&quot;, conv2d_dw_whcn_f16_f32_len, conv2d_dw_whcn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4868:104: error: &#x27;conv2d_dw_cwhn_f16_f32_len&#x27; was not declared in this scope; did you mean &#x27;contig_cpy_f16_f32_len&#x27;?
 4868 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f16_f32, &quot;conv2d_dw_cwhn_f16_f32&quot;, conv2d_dw_cwhn_f16_f32_len, conv2d_dw_cwhn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                                        contig_cpy_f16_f32_len
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4868:132: error: &#x27;conv2d_dw_cwhn_f16_f32_data&#x27; was not declared in this scope; did you mean &#x27;contig_cpy_f16_f32_data&#x27;?
 4868 |     ggml_vk_create_pipeline(device, device-&gt;pipeline_conv2d_dw_cwhn_f16_f32, &quot;conv2d_dw_cwhn_f16_f32&quot;, conv2d_dw_cwhn_f16_f32_len, conv2d_dw_cwhn_f16_f32_data, &quot;main&quot;, 3, sizeof(vk_op_conv2d_dw_push_constants), {512, 1, 1}, {}, 1);
      |                                                                                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                                                                    contig_cpy_f16_f32_data
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4872:121: error: &#x27;topk_moe_f32_len&#x27; was not declared in this scope; did you mean &#x27;soft_max_f32_len&#x27;?
 4872 |             ggml_vk_create_pipeline2(device, device-&gt;pipeline_topk_moe[i][use_push], &quot;topk_moe_f32_&quot;+std::to_string(i), topk_moe_f32_len, topk_moe_f32_data, &quot;main&quot;, 4, sizeof(vk_op_topk_moe_push_constants), {1, 1, 1}, {device-&gt;subgroup_size, 1u&lt;&lt;i, use_push}, 1, true, true, device-&gt;subgroup_size);
      |                                                                                                                         ^~~~~~~~~~~~~~~~
      |                                                                                                                         soft_max_f32_len
ggml/src/ggml-vulkan/ggml-vulkan.cpp:4872:139: error: &#x27;topk_moe_f32_data&#x27; was not declared in this scope; did you mean &#x27;soft_max_f32_data&#x27;?
 4872 |             ggml_vk_create_pipeline2(device, device-&gt;pipeline_topk_moe[i][use_push], &quot;topk_moe_f32_&quot;+std::to_string(i), topk_moe_f32_len, topk_moe_f32_data, &quot;main&quot;, 4, sizeof(vk_op_topk_moe_push_constants), {1, 1, 1}, {device-&gt;subgroup_size, 1u&lt;&lt;i, use_push}, 1, true, true, device-&gt;subgroup_size);
      |                                                                                                                                           ^~~~~~~~~~~~~~~~~
      |                                                                                                                                           soft_max_f32_data
make: *** [Makefile:658: ggml-vulkan.o] Error 1
make: *** Waiting for unfinished jobs....</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- koboldcpp

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- koboldcpp
