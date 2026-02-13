From: "argosnothing" <argosnothing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noogle-search: init at 0.2.0
Date: Fri, 13 Feb 2026 14:29:24 +0000
Message-ID: <487263.rc2804506654@nixpkgs.nixlore.dev>
In-Reply-To: <487263.rc2802564739@nixpkgs.nixlore.dev>
References: <487263@nixpkgs.nixlore.dev> <487263.rc2802564739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487263#discussion_r2804506654
X-GitHub-Login: argosnothing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noogle-search/package.nix b/pkgs/by-name/no/noogle-search/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +        lib.makeBinPath [
> +          bat
> +          fzf
> +          xdg-utils
> +        ]
> +      }
> +  '';
> +

Neat! Made that change. Assuming it tracks the tag
