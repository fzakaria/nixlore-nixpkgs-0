From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 11 Mar 2026 22:19:02 +0000
Message-ID: <498887.rc2921292646@nixpkgs.nixlore.dev>
In-Reply-To: <498887.rc2919278896@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev> <498887.rc2919278896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#discussion_r2921292646
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atuin.nix b/nixos/modules/programs/atuin.nix
> @@ -0,0 +1,195 @@
> [...]
> +
> +    enableZshIntegration = mkEnableOption "Zsh integration" // {
> +      default = true;
> +    };
> +
> +    enableFishIntegration = mkEnableOption "Fish integration" // {
> +      default = true;
> +    };

Good point, left them false by default, same as in home-manager.
