From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Fri, 08 Aug 2025 12:13:40 +0000
Message-ID: <427723.rc2262808699@nixpkgs.nixlore.dev>
In-Reply-To: <427723.rc2262803047@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.rc2262803047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2262808699
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +      walletAddress = lib.mkOption {
> +        type = lib.types.str;
> +        default = "";
> +        description = ''
> +          The Monero wallet address used for mining payouts.
> +        '';
> +      };

this markdown link should be automatically populated with the right option name looking at the other examples

`rg "#opt-services" ./nixos/modules`
