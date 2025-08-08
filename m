From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Fri, 08 Aug 2025 13:20:42 +0000
Message-ID: <427723.rc2262963506@nixpkgs.nixlore.dev>
In-Reply-To: <427723.rc2262769070@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.rc2262769070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2262963506
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,248 @@
> [...]
> +      assertion = cfg.walletAddress != "";
> +      message = ''
> +        A wallet address must be specified.
> +      '';
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ JacoMalan1 ];

This would be much appreciated, I'll add you to the maintainer list.
