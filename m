From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add extraFlags option to slurmctld service
Date: Fri, 02 Jan 2026 03:00:46 +0000
Message-ID: <471996.rc2656766614@nixpkgs.nixlore.dev>
In-Reply-To: <471996.rc2643743852@nixpkgs.nixlore.dev>
References: <471996@nixpkgs.nixlore.dev> <471996.rc2643743852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471996#discussion_r2656766614
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -83,6 +83,25 @@ in
> [...]
>            '';
>          };
> +
> +        flags = lib.mkOption {
> +          type = lib.types.attrsOf (
> +            lib.types.oneOf [
> +              lib.types.str
> +              lib.types.bool

Done.
