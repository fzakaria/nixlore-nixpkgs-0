From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Sat, 20 Jun 2026 18:25:46 +0000
Message-ID: <526691.rc3447250538@nixpkgs.nixlore.dev>
In-Reply-To: <526691.rc3363168777@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev> <526691.rc3363168777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691#discussion_r3447250538
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
> @@ -81,25 +86,31 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    nvidia-cutlass-dsl
>      nvidia-ml-py
>      tabulate
>      torch
>      tqdm
>    ];
>  
> +  doCheck = "TODO";

@GaetanLepage gentle ping
