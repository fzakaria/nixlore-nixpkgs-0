From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: remove with lib
Date: Wed, 22 Oct 2025 16:16:33 +0000
Message-ID: <446700.rc2452633445@nixpkgs.nixlore.dev>
In-Reply-To: <446700.rc2452609020@nixpkgs.nixlore.dev>
References: <446700@nixpkgs.nixlore.dev> <446700.rc2452609020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446700#discussion_r2452633445
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot-base.nix b/nixos/modules/installer/netboot/netboot-base.nix
> @@ -1,7 +1,7 @@
>  # This module contains the basic configuration for building netboot
>  # images
>  
> -{ lib, ... }:
> +{ ... }:

I could, but i much prefer staying by the function syntax. But i could replace it with `_:{}` if you want
