From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Thu, 05 Feb 2026 02:50:53 +0000
Message-ID: <485453.rc2766817849@nixpkgs.nixlore.dev>
In-Reply-To: <485453.patch.ab72ed6346c7@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.patch.ab72ed6346c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2766817849
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/secrets.nix b/lib/contracts/secrets.nix
> @@ -0,0 +1,104 @@
> [...]
> +      default = {
> +        inherit
> +          mode
> +          owner
> +          group
> +          restartUnits
> +          ;
> +      };

You should be able to just do `default = { };` and it'll work because it uses each sub-option's default!
