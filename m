From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.24.0 -> 1.27.1
Date: Fri, 13 Nov 2026 17:54:09 +0000
Message-ID: <580004.rc4566763720@nixpkgs.nixlore.dev>
In-Reply-To: <580004.rc4566759287@nixpkgs.nixlore.dev>
References: <580004@nixpkgs.nixlore.dev> <580004.rc4566759287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580004#discussion_r4566763720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -46,12 +46,13 @@ buildNpmPackage (finalAttrs: {
> [...]
>      repo = "pangolin";
>      tag = finalAttrs.version;
> -    hash = "sha256-EYyqT7yDz1KpkCyb1niOZcSNxkRMJ6LXjuAcXPhemgM=";
> +    hash = "sha256-dhOnxuRW1DXji3TmgyrqR8dO4NAHJucd8EMVF2Ymu1k=";
>    };
>  
> -  nodejs = nodejs_22;
> +  # upstream uses '24.22.1' github.com/fosrl/pangolin/commit/f40cf0f

We do not want to maintain this comment and the short hash is also not stable.
