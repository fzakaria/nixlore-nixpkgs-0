From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Sun, 06 Sep 2026 13:48:51 +0000
Message-ID: <552984.rc3944131433@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3938833570@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3938833570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3944131433
X-GitHub-Login: hrenard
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

I wrote something, but I'm not sure how to check that.
