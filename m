From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchtune: init at 0.6.1
Date: Fri, 21 Nov 2025 09:56:43 +0000
Message-ID: <460933.c3562261124@nixpkgs.nixlore.dev>
In-Reply-To: <460933@nixpkgs.nixlore.dev>
References: <460933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460933#issuecomment-3562261124
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 460933` Commit: `f74caedc8dbf5ec6cc3bff9286cc1f5cf4167885`
> ### `x86_64-linux`
> ❌ 4 packages failed to build:
> 
> 
> ✅ 4 packages built:
> 
> 
> Error logs: `x86_64-linux`
> python312Packages.torchtune
> 
> tests/torchtune/training/checkpointing/test_distributed_checkpointer.py::TestDistributedCheckpointer::test_save_load_checkpoint
>   /nix/store/qd87pbwf1szp292byjz747czz4hn8hpv-python3.12-torch-2.9.1/lib/python3.12/site-packages/torch/distributed/checkpoint/state_dict_loader.py:160: UserWarning: torch.distributed is disabled, unavailable or uninitialized, assuming the intent is to load in a single process.
>     warnings.warn(
> 
> tests/torchtune/training/test_model_util.py::TestDisableDropout::test_disable_dropout
> /build/source/torchtune/training/_model_util.py:20: UserWarning: Found Dropout with value 0.5 in module Dropout(p=0.5, inplace=False). Setting to zero.
> warnings.warn(
> 
> tests/torchtune/training/test_model_util.py::TestDisableDropout::test_disable_dropout
> /build/source/torchtune/training/_model_util.py:20: UserWarning: Found Dropout with value 0.3 in module Dropout(p=0.3, inplace=False). Setting to zero.
> warnings.warn(
> 
> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
> =========================== short test summary info ============================
> FAILED tests/torchtune/models/llama3_1/test_position_embeddings.py::TestLlama3ScaledRoPE::test_forward - AssertionError: actual: -83.151123046875, expected: -83.15229797363281
> FAILED tests/torchtune/models/llama3_1/test_position_embeddings.py::TestLlama3ScaledRoPE::test_forward_with_curr_pos - AssertionError: actual: -83.151123046875, expected: -83.15229797363281
> FAILED tests/torchtune/models/llama3_1/test_position_embeddings.py::TestLlama3ScaledRoPE::test_forward_with_2d_pos_ids - AssertionError: actual: -83.151123046875, expected: -83.15229797363281
> = 3 failed, 696 passed, 100 skipped, 13 deselected, 11 warnings in 87.63s (0:01:27) =
> sys:1: DeprecationWarning: builtin type swigvarlink has no **module** attribute
> 
> python313Packages.torchtune

Probably a CPU-dependent flakiness...
