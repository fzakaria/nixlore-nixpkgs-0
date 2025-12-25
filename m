From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Thu, 25 Dec 2025 15:34:32 +0000
Message-ID: <473479.rc2647123484@nixpkgs.nixlore.dev>
In-Reply-To: <473479.rc2645516278@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev> <473479.rc2645516278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2647123484
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
> @@ -131,6 +135,15 @@ in
> [...]
>  
> +      rest =
> +        { ... }:
> +        {
> +          imports = [ slurmconfig ];
> +          services.slurm = {
> +            rest.enable = true;
> +          };

Yes, please. The one-liner makes the whole setup more readable.
