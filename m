From: "Gipphe" <Gipphe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-sddm: 1.1.0 -> 1.1.2
Date: Mon, 01 Sep 2025 09:24:24 +0000
Message-ID: <431991.rc2313398026@nixpkgs.nixlore.dev>
In-Reply-To: <431991.rc2312669201@nixpkgs.nixlore.dev>
References: <431991@nixpkgs.nixlore.dev> <431991.rc2312669201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431991#discussion_r2313398026
X-GitHub-Login: Gipphe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-sddm/package.nix b/pkgs/by-name/ca/catppuccin-sddm/package.nix
> @@ -2,35 +2,46 @@
> [...]
> +    catppuccin-whiskers
>    ];
>  
>    propagatedBuildInputs = [
>      kdePackages.qtsvg
>    ];
>  
> +  preBuild = ''

Moved to `postPatch`.
