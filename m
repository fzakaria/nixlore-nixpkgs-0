From: "gquetel" <gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlflow: 3.15.2 -> 3.16.0
Date: Tue, 08 Sep 2026 19:22:10 +0000
Message-ID: <561378.c5590567626@nixpkgs.nixlore.dev>
In-Reply-To: <561378@nixpkgs.nixlore.dev>
References: <561378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561378#issuecomment-5590567626
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561378`
Commit: `3d4487d65e23950a04f7404068ee0202720e26a9`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 11 packages built:

- mlflow-server
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow

---

python313Packages.mmcv
<pre>copying mmcv/ops/csrc/pytorch/npu/fused_bias_leakyrelu_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/gather_points_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/group_points_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/ms_deform_attn_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/nms_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/nms_rotated_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/points_in_polygons_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/psa_mask_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/roi_align_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/roi_align_rotated_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/roi_pool_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/rotated_feature_align_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/stack_ball_query_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/stack_group_points_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/three_interpolate_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/voxelization_npu.cpp -&gt; build/lib.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/npu
running build_ext
building &#x27;mmcv._ext&#x27; extension
creating /build/source/build/temp.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch
creating /build/source/build/temp.linux-x86_64-cpython-313/mmcv/ops/csrc/pytorch/cpu</pre>

python314Packages.mmcv
<pre>copying mmcv/ops/csrc/pytorch/npu/fused_bias_leakyrelu_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/gather_points_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/group_points_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/ms_deform_attn_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/nms_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/nms_rotated_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/points_in_polygons_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/psa_mask_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/roi_align_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/roi_align_rotated_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/roi_pool_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/rotated_feature_align_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/stack_ball_query_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/stack_group_points_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/three_interpolate_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
copying mmcv/ops/csrc/pytorch/npu/voxelization_npu.cpp -&gt; build/lib.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/npu
running build_ext
building &#x27;mmcv._ext&#x27; extension
creating /build/source/build/temp.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch
creating /build/source/build/temp.linux-x86_64-cpython-314/mmcv/ops/csrc/pytorch/cpu</pre>
