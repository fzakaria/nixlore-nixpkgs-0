From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx-loader: improve descriptions
Date: Thu, 05 Nov 2026 17:19:17 +0000
Message-ID: <582932.rc4483650839@nixpkgs.nixlore.dev>
In-Reply-To: <582932.patch.9df0c376483e@nixpkgs.nixlore.dev>
References: <582932@nixpkgs.nixlore.dev> <582932.patch.9df0c376483e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582932#discussion_r4483650839
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -87,5 +87,8 @@ in
>      };
>    };
>  
> -  meta.maintainers = with lib.maintainers; [ ccicnce113424 ];
> +  meta.maintainers = with lib.maintainers; [
> +    ccicnce113424
> +    Gliczy
> +  ];

We should add pkgs.scx.full.meta.maintainers; instead.
