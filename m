From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchao: disable failing test on darwin
Date: Sun, 14 Jun 2026 22:42:01 +0000
Message-ID: <531783.rc3410376827@nixpkgs.nixlore.dev>
In-Reply-To: <531783.patch.48e6d9662e37@nixpkgs.nixlore.dev>
References: <531783@nixpkgs.nixlore.dev> <531783.patch.48e6d9662e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531783#discussion_r3410376827
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
> @@ -325,13 +325,15 @@ buildPythonPackage (finalAttrs: {
> [...]
>  
>      # AssertionError: Torch not compiled with CUDA enabled
>      "test/integration/test_integration.py"
>  
>      # Wants network access
>      "test/test_low_bit_optim.py::TestQuantize::test_bf16_stochastic_round_dtensor_device_mps_compile_False"
>      "test/test_low_bit_optim.py::TestQuantize::test_bf16_stochastic_round_dtensor_device_mps_compile_True"
> +

?
