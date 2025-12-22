From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add extraFlags option to slurmctld service
Date: Mon, 22 Dec 2025 03:20:16 +0000
Message-ID: <471996.rc2638512913@nixpkgs.nixlore.dev>
In-Reply-To: <471996.rc2637933072@nixpkgs.nixlore.dev>
References: <471996@nixpkgs.nixlore.dev> <471996.rc2637933072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471996#discussion_r2638512913
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -83,6 +83,25 @@ in
>              slurm to work properly (see `services.munge.password`).
>            '';
>          };
> +
> +        flag = lib.mkOption {

> Using `flags` or `extraFlags` would be better

Done.
