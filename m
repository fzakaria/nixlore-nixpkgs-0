From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: remove with lib
Date: Thu, 23 Oct 2025 16:38:46 +0000
Message-ID: <446700.rc2455968600@nixpkgs.nixlore.dev>
In-Reply-To: <446700.rc2452609020@nixpkgs.nixlore.dev>
References: <446700@nixpkgs.nixlore.dev> <446700.rc2452609020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446700#discussion_r2455968600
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

Alright. After further deliberation (and other opinions), i have decided to just make it a set. Should be marginally faster
