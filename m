From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:12:23 +0000
Message-ID: <437723.rc2402887922@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.e3adc1f6feb3@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.e3adc1f6feb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402887922
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_nvml_dev.nix b/pkgs/development/cuda-modules/packages/cuda_nvml_dev.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "include"
> +    "stubs"
> +  ];
> +
> +  # TODO(@connorbaker): Add a setup hook to the outputStubs output to automatically replace rpath entries
> +  # containing the stubs output with the driver link.
> +
> +  allowFHSReferences = true;

What's keeping FHS references around?
