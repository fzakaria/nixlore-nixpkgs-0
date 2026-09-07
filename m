From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-cccl: init at 1.2.0
Date: Mon, 07 Sep 2026 19:18:36 +0000
Message-ID: <550937.rc3952173430@nixpkgs.nixlore.dev>
In-Reply-To: <550937.patch.5088bc9cc3fc@nixpkgs.nixlore.dev>
References: <550937@nixpkgs.nixlore.dev> <550937.patch.5088bc9cc3fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550937#discussion_r3952173430
X-GitHub-Login: ethancedwards8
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

are we waiting on numba-cuda to merge this? enabling these eventually would be nice but disabling for now is fine i think
