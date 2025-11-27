From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: add option to retrieve generated config file
Date: Thu, 27 Nov 2025 03:26:05 +0000
Message-ID: <465448.rc2567066068@nixpkgs.nixlore.dev>
In-Reply-To: <465448.patch.21c25b0162c3@nixpkgs.nixlore.dev>
References: <465448@nixpkgs.nixlore.dev> <465448.patch.21c25b0162c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465448#discussion_r2567066068
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -35,6 +35,14 @@ in
>  
>        package = lib.mkPackageOption pkgs "headscale" { };
>  
> +      configFile = lib.mkOption {
> +        type = lib.types.package;

Thank you, copy-paste is hard.
