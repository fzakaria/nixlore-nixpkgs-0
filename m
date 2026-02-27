From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.instructor: 1.14.4 -> 1.14.5
Date: Fri, 27 Feb 2026 17:30:37 +0000
Message-ID: <494122.rc2865418501@nixpkgs.nixlore.dev>
In-Reply-To: <494122.rc2856373364@nixpkgs.nixlore.dev>
References: <494122@nixpkgs.nixlore.dev> <494122.rc2856373364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494122#discussion_r2865418501
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
> @@ -35,28 +35,47 @@
> [...]
> -    tag = version;
> -    hash = "sha256-MQx1FOh2bwbkDbvR6aP5z071xwbGT8bxK9OjhskdVyI=";
> +    tag = finalAttrs.version;
> +    hash = "sha256-bhpmR8sGDTjHw9JBa5oz4vHEF3gJT/fvvoCvPfYkJEQ=";
>    };
>  
> -  sourceRoot = "${src.name}/lib/crewai";
> +  postPatch = ''

Unfortunately a patch would not work as the file is in a parent directory of `sourceRoot`.
