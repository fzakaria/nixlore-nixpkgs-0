From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.orbax-checkpoint: 0.11.28 -> 0.11.30
Date: Thu, 27 Nov 2025 20:23:02 +0000
Message-ID: <465625.rc2569909594@nixpkgs.nixlore.dev>
In-Reply-To: <465625.rc2569891259@nixpkgs.nixlore.dev>
References: <465625@nixpkgs.nixlore.dev> <465625.rc2569891259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465625#discussion_r2569909594
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -115,6 +113,26 @@ buildPythonPackage rec {
> [...]
> +    "orbax/checkpoint/_src/testing/benchmarks/checkpoint_policy_benchmark_test.py"
> +    "orbax/checkpoint/_src/testing/benchmarks/core/config_parsing_test.py"
> +    "orbax/checkpoint/_src/testing/benchmarks/core/core_test.py"
> +    "orbax/checkpoint/_src/testing/benchmarks/core/metric_test.py"
> +    "orbax/checkpoint/_src/testing/benchmarks/emergency_checkpoint_manager_benchmark_test.py"
> +    "orbax/checkpoint/_src/testing/benchmarks/multihost_dispatchers_benchmark_test.py"
> +    "orbax/checkpoint/_src/testing/benchmarks/pytree_checkpoint_benchmark_test.py"
> +    "orbax/checkpoint/_src/testing/benchmarks/single_replica_benchmark_test.py"

#465729
