From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Fri, 29 Aug 2025 23:27:30 +0000
Message-ID: <431973.rc2311656670@nixpkgs.nixlore.dev>
In-Reply-To: <431973.patch.ab2d7e401689@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev> <431973.patch.ab2d7e401689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#discussion_r2311656670
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -216,6 +219,7 @@ let
>        rocm-comgr
>        rocm-device-libs
>        rocm-runtime
> +      rocm-smi

Where is this used? https://github.com/search?q=repo%3Apytorch%2Fpytorch%20rocm-smi&type=code
