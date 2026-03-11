From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torchcodec: inherit cudaSupport from torch
Date: Wed, 11 Mar 2026 00:12:22 +0000
Message-ID: <498205.rc2915170193@nixpkgs.nixlore.dev>
In-Reply-To: <498205.rc2913628404@nixpkgs.nixlore.dev>
References: <498205@nixpkgs.nixlore.dev> <498205.rc2913628404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498205#discussion_r2915170193
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
> @@ -21,7 +19,8 @@
>    pytestCheckHook,
>    torchvision,
>  
> -  cudaSupport ? config.cudaSupport,
> +  cudaSupport ? torch.cudaSupport,
> +  cudaPackages,

I agree.
Actually, what was your initial motivation for this change @caniko? Did you encounter an issue when using those packages?
