From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.instructor: 1.14.4 -> 1.14.5
Date: Thu, 26 Feb 2026 01:25:53 +0000
Message-ID: <494122.rc2856373364@nixpkgs.nixlore.dev>
In-Reply-To: <494122.patch.44843cf9820f@nixpkgs.nixlore.dev>
References: <494122@nixpkgs.nixlore.dev> <494122.patch.44843cf9820f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494122#discussion_r2856373364
X-GitHub-Login: NickCao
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

This feels excessive, maybe use a patch?
