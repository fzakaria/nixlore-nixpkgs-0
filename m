From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_21: 21.1.2 -> 21.1.7
Date: Sun, 07 Dec 2025 17:00:01 +0000
Message-ID: <459683.rc2596446103@nixpkgs.nixlore.dev>
In-Reply-To: <459683.patch.80757542e462@nixpkgs.nixlore.dev>
References: <459683@nixpkgs.nixlore.dev> <459683.patch.80757542e462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459683#discussion_r2596446103
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -25,7 +25,7 @@ let
>      "18.1.8".officialRelease.sha256 = "sha256-iiZKMRo/WxJaBXct9GdAcAT3cz9d9pnAcO1mmR6oPNE=";
>      "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
>      "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
> -    "21.1.2".officialRelease.sha256 = "sha256-SgZdBL0ivfv6/4EqmPQ+I57qT2t6i/rqnm20+T1BsFY=";
> +    "21.1.7".officialRelease.sha256 = "sha256-nuFnzfj2tSIdawLb6aZkz4xv7nD6sHGqpKOInHwmUlg=";

When building this change, this hash was not working, the correct one being `sha256-SaRJ7+iZMhhBdcUDuJpMAY4REQVhrvYMqI2aq3Kz08o=` instead
