From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] audit: 4.1.1-unstable-2025-08-01 -> 4.1.2, cleanup
Date: Thu, 11 Sep 2025 08:28:34 +0000
Message-ID: <441506.rc2339422866@nixpkgs.nixlore.dev>
In-Reply-To: <441506.rc2336603904@nixpkgs.nixlore.dev>
References: <441506@nixpkgs.nixlore.dev> <441506.rc2336603904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441506#discussion_r2339422866
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -2,46 +2,56 @@
> [...]
>      repo = "audit-userspace";
> -    rev = "bee5984843d0b38992a369825a87a65fb54b18fc"; # musl fixes, --disable-legacy-actions and --runstatedir support
> -    hash = "sha256-l3JHWEHz2xGrYxEvfCUD29W8xm5llUnXwX5hLymRG74=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-pEBnDqvTf1sGWNeT17vyLJ/hddtc8Osbz91Vf7YNvmM=";
>    };
>  
> +  patches = [

done
