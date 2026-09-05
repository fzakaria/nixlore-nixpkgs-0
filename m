From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Sat, 05 Sep 2026 00:35:58 +0000
Message-ID: <552984.rc3938833570@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3938833570
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +        sqlite
> +      ]
> +    }
> +    export PATH=${
> +      lib.makeBinPath [
> +        finalAttrs.nodejs
> +        ffmpeg
> +        yt-dlp

Upstream dockerfile [includes](https://github.com/lklynet/aurral/blob/main/Dockerfile#L48) some fonts that are then used to render artwork for playlists. I think you need to include them here.
