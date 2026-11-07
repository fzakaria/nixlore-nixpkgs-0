From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.24.0 -> 1.27.1
Date: Sat, 07 Nov 2026 11:32:27 +0000
Message-ID: <580004.rc4501508285@nixpkgs.nixlore.dev>
In-Reply-To: <580004.rc4459474176@nixpkgs.nixlore.dev>
References: <580004@nixpkgs.nixlore.dev> <580004.rc4459474176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580004#discussion_r4501508285
X-GitHub-Login: jackrosenberg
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

yea it was just a placeholder for myself until the versions matched :)
