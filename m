From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepspeed: 0.19.6 -> 0.19.9
Date: Fri, 30 Oct 2026 16:19:17 +0000
Message-ID: <580931.c6527650234@nixpkgs.nixlore.dev>
In-Reply-To: <580931@nixpkgs.nixlore.dev>
References: <580931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580931#issuecomment-6527650234
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580931`
Commit: `84b325183fa86c531d1375c46bde03617960b35b`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python313Packages.deepspeed
- python314Packages.deepspeed

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python313Packages.deepspeed
- python314Packages.deepspeed

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.deepspeed
- python314Packages.deepspeed

---

python313Packages.deepspeed
<pre>FAILED tests/unit/runtime/half_precision/test_dynamic_loss_scale.py::TestZeroStage0Hysteresis::test_hysteresis_survives_a_checkpoint[FP16_UnfusedOptimizer] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[10000.0-shape0] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[10000.0-shape1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[10000.0-shape2] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[100000.0-shape0] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[100000.0-shape1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[100000.0-shape2] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[10000000000.0-shape0] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[10000000000.0-shape1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[10000000000.0-shape2] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[1000000000000000.0-shape0] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[1000000000000000.0-shape1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[1000000000000000.0-shape2] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/runtime/test_chunked_cross_entropy.py::test_matches_hugging_face_loss_and_gradient[None-dtype1-torch] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/runtime/test_chunked_cross_entropy.py::test_matches_hugging_face_loss_and_gradient[7-dtype1-torch] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/sequence_parallelism/test_vocab_parallel_linear_cross_entropy.py::test_fp16_loss_scale_does_not_overflow - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/sequence_parallelism/test_vocab_parallel_linear_cross_entropy.py::test_fp16_hidden_gradient_blocks_that_cancel_stay_finite - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/sequence_parallelism/test_vocab_parallel_linear_cross_entropy.py::test_fp16_product_cancelled_by_bias_stays_finite - RuntimeError: Failed to initialize cpuinfo!
= 34 failed, 2596 passed, 2343 skipped, 2 xfailed, 1207 warnings, 43 subtests passed in 145.03s (0:02:25) =
/build/pytorch/third_party/ideep/mkl-dnn/third_party/xbyak_aarch64/src/util_impl_linux.h, 444: Can&#x27;t open MIDR_EL1 sysfs entry</pre>

python314Packages.deepspeed
<pre>FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[100000.0-shape2] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[10000000000.0-shape0] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[10000000000.0-shape1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[10000000000.0-shape2] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[1000000000000000.0-shape0] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[1000000000000000.0-shape1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/ops/muon/test_muon_gram_normalization.py::test_gram_normalization_preserves_large_finite_gradient_direction[1000000000000000.0-shape2] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/sequence_parallelism/test_vocab_parallel_linear_cross_entropy.py::test_fp16_loss_scale_does_not_overflow - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/sequence_parallelism/test_vocab_parallel_linear_cross_entropy.py::test_fp16_hidden_gradient_blocks_that_cancel_stay_finite - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/sequence_parallelism/test_vocab_parallel_linear_cross_entropy.py::test_fp16_product_cancelled_by_bias_stays_finite - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/runtime/test_chunked_cross_entropy.py::test_matches_hugging_face_loss_and_gradient[None-dtype1-torch] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/v1/runtime/test_chunked_cross_entropy.py::test_matches_hugging_face_loss_and_gradient[7-dtype1-torch] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/runtime/half_precision/test_dynamic_loss_scale.py::TestZeroStage0Hysteresis::test_hysteresis[FP16_Optimizer] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/runtime/half_precision/test_dynamic_loss_scale.py::TestZeroStage0Hysteresis::test_hysteresis[FP16_UnfusedOptimizer] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/runtime/half_precision/test_dynamic_loss_scale.py::TestZeroStage0Hysteresis::test_consecutive_hysteresis[FP16_Optimizer] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/runtime/half_precision/test_dynamic_loss_scale.py::TestZeroStage0Hysteresis::test_consecutive_hysteresis[FP16_UnfusedOptimizer] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/runtime/half_precision/test_dynamic_loss_scale.py::TestZeroStage0Hysteresis::test_hysteresis_survives_a_checkpoint[FP16_Optimizer] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/unit/runtime/half_precision/test_dynamic_loss_scale.py::TestZeroStage0Hysteresis::test_hysteresis_survives_a_checkpoint[FP16_UnfusedOptimizer] - RuntimeError: Failed to initialize cpuinfo!
= 34 failed, 2596 passed, 2343 skipped, 2 xfailed, 1002 warnings, 43 subtests passed in 780.55s (0:13:00) =
/build/pytorch/third_party/ideep/mkl-dnn/third_party/xbyak_aarch64/src/util_impl_linux.h, 444: Can&#x27;t open MIDR_EL1 sysfs entry</pre>

---

python313Packages.deepspeed
<pre>FAILED tests/unit/v1/zero/test_zero_user_backward.py::TestUnmanagedGradientAccumulationCoalesceValidation::test_unmanaged_rejects_coalesce_grad_reduction[1] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_grad_and_value_through_engine[2] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_user_backward.py::TestUnmanagedGradientAccumulationCoalesceValidation::test_unmanaged_rejects_coalesce_grad_reduction[2] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_jacrev_through_engine[0] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_jacrev_through_engine[1] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_jacrev_through_engine[2] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_vmap_grad_through_engine[0] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_vmap_grad_through_engine[1] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_vmap_grad_through_engine[2] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_grad_not_scaled_by_gas[0] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_grad_not_scaled_by_gas[1] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_grad_not_scaled_by_gas[2] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_engine_backward_still_works[0] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_engine_backward_still_works[1] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_engine_backward_still_works[2] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestZero0DirectBackwardStillRaises::test_direct_backward_raises_without_functorch - KeyError: &#x27;flags&#x27;
ERROR tests/unit/checkpoint/test_fp32_master_only.py::test_universal_dp_change_keeps_masters_and_drops_moments - AssertionError: [(0, 1), (1, 1)]
ERROR tests/unit/checkpoint/test_fp32_master_only.py::test_legacy_dp_change_rejects_incompatible_fp32_partitions - AssertionError: [(0, 1), (1, 1)]
ERROR tests/unit/checkpoint/test_fp32_master_only.py::test_elastic_dp_change_repartitions_masters_and_drops_moments - AssertionError: [(0, 1), (1, 1)]
= 247 failed, 2385 passed, 2352 skipped, 2 xfailed, 549 warnings, 3 errors, 43 subtests passed in 694.89s (0:11:34) =</pre>

python314Packages.deepspeed
<pre>FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_jacrev_through_engine[2] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_user_backward.py::TestUnmanagedGradientAccumulationCoalesceValidation::test_unmanaged_rejects_coalesce_grad_reduction[1] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_functorch_linear.py::TestZeroLinearAutocast::test_backward_with_autocast - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_vmap_grad_through_engine[0] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_user_backward.py::TestUnmanagedGradientAccumulationCoalesceValidation::test_unmanaged_rejects_coalesce_grad_reduction[2] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_functorch_linear.py::TestZeroLinearAutocast::test_no_autocast_leak_into_backward - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_vmap_grad_through_engine[1] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_functorch_linear.py::TestZeroLinearAutocast::test_setup_context_stores_autocast_attrs - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_vmap_grad_through_engine[2] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_grad_not_scaled_by_gas[0] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_grad_not_scaled_by_gas[1] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_grad_not_scaled_by_gas[2] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_engine_backward_still_works[0] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_engine_backward_still_works[1] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestEngineTorchFunc::test_engine_backward_still_works[2] - KeyError: &#x27;flags&#x27;
FAILED tests/unit/v1/zero/test_zero_torch_func.py::TestZero0DirectBackwardStillRaises::test_direct_backward_raises_without_functorch - KeyError: &#x27;flags&#x27;
ERROR tests/unit/checkpoint/test_fp32_master_only.py::test_universal_dp_change_keeps_masters_and_drops_moments - AssertionError: [(0, 1), (1, 1)]
ERROR tests/unit/checkpoint/test_fp32_master_only.py::test_legacy_dp_change_rejects_incompatible_fp32_partitions - AssertionError: [(0, 1), (1, 1)]
ERROR tests/unit/checkpoint/test_fp32_master_only.py::test_elastic_dp_change_repartitions_masters_and_drops_moments - AssertionError: [(0, 1), (1, 1)]
= 247 failed, 2385 passed, 2352 skipped, 2 xfailed, 638 warnings, 3 errors, 43 subtests passed in 322.38s (0:05:22) =</pre>
