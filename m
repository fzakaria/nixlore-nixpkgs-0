From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Wed, 24 Dec 2025 17:51:03 +0000
Message-ID: <473479.rc2646106478@nixpkgs.nixlore.dev>
In-Reply-To: <473479.rc2645516278@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev> <473479.rc2645516278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2646106478
X-GitHub-Login: lisanna-dettwyler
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

Intent here was to copy the style of enabling the other Slurm services. Should I change it?
