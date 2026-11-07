From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.15.13 -> 1.15.16
Date: Sat, 07 Nov 2026 10:10:11 +0000
Message-ID: <584169.rc4501248999@nixpkgs.nixlore.dev>
In-Reply-To: <584169.patch.19375cd0259c@nixpkgs.nixlore.dev>
References: <584169@nixpkgs.nixlore.dev> <584169.patch.19375cd0259c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584169#discussion_r4501248999
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
> @@ -22,32 +22,23 @@ let
> [...]
>      owner = "Vendicated";
>      repo = "Vencord";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-YuzFkZafNJ0brt2S3gg+pm6xYXZEAjBkDH76cb0dmd8=";
> +    hash = "sha256-aUJubLJpyLAZWiOezqFxPY6oVPgWVPQpajFqrJvrO9U=";
>    };
>  
> -  patches = [ ./fix-deps.patch ];

Also remove the patch file if it's no longer necessary.
