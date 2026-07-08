From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] orca-slicer: 2.4.1 -> 2.4.2
Date: Wed, 08 Jul 2026 02:41:21 +0000
Message-ID: <539441.rc3540885993@nixpkgs.nixlore.dev>
In-Reply-To: <539441.patch.db9c29bbcc4e@nixpkgs.nixlore.dev>
References: <539441@nixpkgs.nixlore.dev> <539441.patch.db9c29bbcc4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539441#discussion_r3540885993
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -63,13 +63,13 @@ in
> [...]
>      owner = "OrcaSlicer";
>      repo = "OrcaSlicer";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-NJvJAQfkacMjMIirAoOND/G1GaXeMcNleiGQKoe+654=";
> +    hash = "sha256-gUwLC0XkeohEdL0EScdOrA8MWXGuR8kUfezoQsk9i/A=";
>    };
>  
>    __structuredAttrs = true;

We could temporarily disable `__structuredAttrs` to resolve #539102, but the fix is already in `staging-next`.
