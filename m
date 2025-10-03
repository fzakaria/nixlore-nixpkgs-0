From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:17:01 +0000
Message-ID: <437723.rc2402900822@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.9c5a55ebe15f@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.9c5a55ebe15f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402900822
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudnn_samples.nix b/pkgs/development/cuda-modules/packages/cudnn_samples.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  brokenAssertions = [
> +    {
> +      message = "FreeImage is required as a subdirectory and @connorbaker has not yet patched the build to find it";
> +      assertion = false;
> +    }
> +  ];

Consider just removing this package until ready to tackle FreeImage.
