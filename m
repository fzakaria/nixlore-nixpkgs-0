From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchao, python3Packages.torchtune: disable tests that fail on darwin, adopt
Date: Wed, 24 Dec 2025 04:58:14 +0000
Message-ID: <471546.c3688683711@nixpkgs.nixlore.dev>
In-Reply-To: <471546@nixpkgs.nixlore.dev>
References: <471546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471546#issuecomment-3688683711
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471546`
Commit: [`d13c7957425be610d81bf228ca3400b69f98686e`](https://github.com/NixOS/nixpkgs/commit/d13c7957425be610d81bf228ca3400b69f98686e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d13c7957425be610d81bf228ca3400b69f98686e..pull/471546/head))
Merge: [`fada206087c4602aecdf1d81c90c4e131ce83036`](https://github.com/NixOS/nixpkgs/commit/fada206087c4602aecdf1d81c90c4e131ce83036)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20477348550

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471546-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xnbl641m4nbvac2f10dwif447gxhanh3-python3.12-executorch-1.0.1 \
  /nix/store/rv2871s9g1w0rwj5xq4gyzl9gh8widk7-python3.12-executorch-1.0.1-dist \
  /nix/store/sfgyk2yzax2fn820y5av5m8ipa5rha4y-python3.12-torchtune-0.6.1 \
  /nix/store/i7qd1gpn85351w6bjll9xa777cw181rx-python3.12-torchtune-0.6.1-dist \
  /nix/store/z2syixmghq29p3ij6h4j67a27q4pwlhm-python3.13-executorch-1.0.1 \
  /nix/store/fmbisa90x09sbxmsim75pip1x64jp1lg-python3.13-executorch-1.0.1-dist \
  /nix/store/qh8s1iyj18994vh1ibrvkwlzkpkk0zwf-python3.13-torchtune-0.6.1 \
  /nix/store/ar9j06f1dwvdil2lb5rawswmp08xl3jv-python3.13-torchtune-0.6.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471546-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m2lj323630mh4f891zlb58hnkwqmksfi-python3.12-torchtune-0.6.1 \
  /nix/store/pl6izyvxzbqapm70ipv27cbi0iivn4i9-python3.12-torchtune-0.6.1-dist \
  /nix/store/244lq3xalqkvkg1z9fwrf72c3220hkm0-python3.13-torchtune-0.6.1 \
  /nix/store/qr7jbnpg9c479c6sk79llqxiapc2p6lb-python3.13-torchtune-0.6.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471546-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mjksy8hfpwsqw8nwbr1dcd3js0kv3pwx-python3.13-torchao-0.14.1 \
  /nix/store/ngvy46vgsyzcgsi7sz0zjvh6cscrq6vv-python3.13-torchao-0.14.1-dist \
  /nix/store/17ldih0fpmbfgsja9wpsn5hr942kfk8a-python3.13-torchtune-0.6.1 \
  /nix/store/p5c7wnfcbikffrcc3cby3n7cn2cy6zzz-python3.13-torchtune-0.6.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.executorch
- python312Packages.executorch.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.torchao
- python312Packages.torchao.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---

Error logs: `x86_64-darwin`

python312Packages.torchao
<pre>  1. Eager mode quantization (torch.ao.quantization.quantize, torch.ao.quantization.quantize_dynamic), please migrate to use torchao eager mode quantize_ API instead
  2. FX graph mode quantization (torch.ao.quantization.quantize_fx.prepare_fx,torch.ao.quantization.quantize_fx.convert_fx, please migrate to use torchao pt2e quantization API instead (prepare_pt2e, convert_pt2e)
  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    torch.ao.quantization.prepare(model, inplace=True)

test/dtypes/test_nf4.py::TestNF4Linear::test_to_copy_bfloat16
test/dtypes/test_nf4.py::TestNF4Linear::test_to_copy_float16
test/dtypes/test_nf4.py::TestNF4Linear::test_to_copy_float32
  /nix/build/nix-4836-3286351097/source/test/dtypes/test_nf4.py:223: FutureWarning: `torch.testing.assert_allclose()` is deprecated since 1.12 and will be removed in a future release. Please use `torch.testing.assert_close()` instead. You can find detailed upgrade instructions in https://github.com/pytorch/pytorch/issues/61844.
    torch.testing.assert_allclose(input_tensor, nf4_to_dtype, atol=0.13, rtol=0.13)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/prototype/test_spinquant.py::test_spinquant_no_quantization[cpu] - AssertionError: Tensor-likes are not close!

Mismatched elements: 512000 / 512000 (100.0%)
Greatest absolute difference: nan at index (0, 0, 0) (up to 0.05 allowed)
Greatest relative difference: nan at index (0, 0, 0) (up to 0.01 allowed)
=== 1 failed, 1169 passed, 5934 skipped, 653 warnings in 3462.22s (0:57:42) ====</pre>

python313Packages.torchao
<pre>test/dtypes/test_nf4.py::TestNF4Linear::test_to_copy_float16
test/dtypes/test_nf4.py::TestNF4Linear::test_to_copy_float32
  /nix/build/nix-4836-3286351095/source/test/dtypes/test_nf4.py:223: FutureWarning: `torch.testing.assert_allclose()` is deprecated since 1.12 and will be removed in a future release. Please use `torch.testing.assert_close()` instead. You can find detailed upgrade instructions in https://github.com/pytorch/pytorch/issues/61844.
    torch.testing.assert_allclose(input_tensor, nf4_to_dtype, atol=0.13, rtol=0.13)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/prototype/test_spinquant.py::test_spinquant_no_quantization[cpu]
FAILED test/quantization/test_qat.py::TestQAT::test_qat_8da4w_prepare_vs_convert_bfloat16 - AssertionError: Scalars are not equal!

Expected 0 but got 1.
Absolute difference: 1
Relative difference: inf
1/1000 trials did not match exactly, average sqnr = nan

To execute this test, run the following from the base repo dir:
    python test/quantization/test_qat.py TestQAT.test_qat_8da4w_prepare_vs_convert_bfloat16

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
=== 2 failed, 1168 passed, 5934 skipped, 655 warnings in 3513.27s (0:58:33) ====</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.torchao
- python312Packages.torchao.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist

  :white_check_mark: 4 packages built:

- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---

Error logs: `aarch64-darwin`

python312Packages.torchao
<pre>  /nix/store/92x2qxai9bzg199llhisqhiprd2hn2wj-python3.12-torchao-0.14.1/lib/python3.12/site-packages/torchao/prototype/sparsity/pruner/prune_functions.py:347: UserWarning: Converting a tensor with requires_grad=True to a scalar may lead to unexpected behavior.
  Consider using tensor.detach() first. (Triggered internally at /private/tmp/nix-build-python3.12-torch-2.9.1.drv-2/pytorch/torch/csrc/autograd/generated/python_variable_methods.cpp:837.)
    flattened_pruned_biases = torch.tensor(

test/quantization/pt2e/test_graph_utils.py::TestGraphUtils::test_conv_bn_conv_relu
  /nix/build/nix-8008-3260765768/source/test/quantization/pt2e/test_graph_utils.py:42: FutureWarning: export(f, *args, **kwargs) is deprecated, use export(f)(*args, **kwargs) instead.  If you don&#x27;t migrate, we may break your export call in the future if your user defined kwargs conflict with future kwargs added to export(f).
    m, guards = torchdynamo.export(  # noqa: F841©

test/quantization/pt2e/test_graph_utils.py::TestGraphUtils::test_conv_bn_relu
  /nix/build/nix-8008-3260765768/source/test/quantization/pt2e/test_graph_utils.py:86: FutureWarning: export(f, *args, **kwargs) is deprecated, use export(f)(*args, **kwargs) instead.  If you don&#x27;t migrate, we may break your export call in the future if your user defined kwargs conflict with future kwargs added to export(f).
    m, guards = torchdynamo.export(  # noqa: F841

test/quantization/pt2e/test_graph_utils.py::TestGraphUtils::test_customized_equivalet_types_dict
  /nix/build/nix-8008-3260765768/source/test/quantization/pt2e/test_graph_utils.py:118: FutureWarning: export(f, *args, **kwargs) is deprecated, use export(f)(*args, **kwargs) instead.  If you don&#x27;t migrate, we may break your export call in the future if your user defined kwargs conflict with future kwargs added to export(f).
    m, guards = torchdynamo.export(  # noqa: F841

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/prototype/test_spinquant.py::test_spinquant_no_quantization[cpu]
=== 1 failed, 2796 passed, 4316 skipped, 2576 warnings in 4620.52s (1:17:00) ===</pre>
