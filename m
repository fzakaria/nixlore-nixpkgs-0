From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: rename to antigravity-ide; 1.23.2 -> 2.1.1
Date: Fri, 22 May 2026 05:32:32 +0000
Message-ID: <522168.rc3286043151@nixpkgs.nixlore.dev>
In-Reply-To: <522168.patch.9e3794090106@nixpkgs.nixlore.dev>
References: <522168@nixpkgs.nixlore.dev> <522168.patch.9e3794090106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522168#discussion_r3286043151
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-ide/package.nix b/pkgs/by-name/an/antigravity-ide/package.nix
> @@ -72,6 +72,11 @@ buildVscode {
> [...]
>        Zaczero
> +      schembriaiden
>      ];
>    };
> -}
> +}).overrideAttrs
> +  (old: {
> +    strictDeps = true;

Can add it into buildVscode works?
