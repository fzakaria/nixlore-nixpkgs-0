From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-cccl: init at 1.2.0
Date: Sat, 19 Sep 2026 09:46:39 +0000
Message-ID: <550937.rc4052801053@nixpkgs.nixlore.dev>
In-Reply-To: <550937.rc3952173430@nixpkgs.nixlore.dev>
References: <550937@nixpkgs.nixlore.dev> <550937.rc3952173430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550937#discussion_r4052801053
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-cccl/default.nix b/pkgs/development/python-modules/cuda-cccl/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +    "test_select_stateful_threshold"
> +    "test_select_with_side_effect_counting_rejects"
> +    "test_stateful_caching_same_dtype_different_values"
> +    "test_stateful_transform_same_bytecode_different_sizes"
> +    "test_unary_transform_stateful_closure_factory"
> +    "test_unary_transform_stateful_counting"
> +    "test_unary_transform_stateful_multiple_arrays"
> +    "test_unary_transform_stateful_state_updates"

Turns out 1.2.0 doesn't need `numba-cuda` anymore, but [numba-cuda-mlir](https://github.com/NVIDIA/numba-cuda-mlir) which looks like a nightmare to package...
