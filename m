From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Wed, 24 Dec 2025 11:47:03 +0000
Message-ID: <473479.rc2645516278@nixpkgs.nixlore.dev>
In-Reply-To: <473479.patch.f83670934aa0@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev> <473479.patch.f83670934aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2645516278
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

```suggestion
          services.slurm.rest.enable = true;
```
