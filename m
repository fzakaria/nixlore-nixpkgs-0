From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: allow excluding more packages
Date: Mon, 08 Jun 2026 06:37:17 +0000
Message-ID: <529094.rc3371225405@nixpkgs.nixlore.dev>
In-Reply-To: <529094.patch.6bf70454f975@nixpkgs.nixlore.dev>
References: <529094@nixpkgs.nixlore.dev> <529094.patch.6bf70454f975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529094#discussion_r3371225405
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -45,7 +45,7 @@ in
>      };
>  
>      environment.plasma6.excludePackages = mkOption {
> -      description = "List of default packages to exclude from the configuration";
> +      description = "List of packages to exclude from the configuration. You can use this to remove some optional parts of Plasma, and also to remove packages automatically added to support other enabled options.";

> and also to remove packages automatically added to support other enabled option

This _really_ does not scan for me tbh. Like without any extra context I think this will just confuse people. Can't think of a good wording right now though...
