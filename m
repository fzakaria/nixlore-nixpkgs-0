From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdePackages: Gear 25.08 -> 25.12
Date: Thu, 11 Dec 2025 14:26:20 +0000
Message-ID: <464987.rc2610795646@nixpkgs.nixlore.dev>
In-Reply-To: <464987.patch.51e713ac9a97@nixpkgs.nixlore.dev>
References: <464987@nixpkgs.nixlore.dev> <464987.patch.51e713ac9a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464987#discussion_r2610795646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -37,21 +37,20 @@ let
> [...]
> -        gear = debugAlias gear;
> -        plasma = debugAlias plasma;
> +        inherit
> +          sources
> +          frameworks
> +          gear
> +          plasma
> +          ;

Do we create more hydra jobs now?
