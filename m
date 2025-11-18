From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-normalize: 1.31.3 -> 1.36.0
Date: Tue, 18 Nov 2025 09:23:13 +0000
Message-ID: <462832.rc2537064980@nixpkgs.nixlore.dev>
In-Reply-To: <462832.patch.00557ada7d4e@nixpkgs.nixlore.dev>
References: <462832@nixpkgs.nixlore.dev> <462832.patch.00557ada7d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462832#discussion_r2537064980
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffmpeg-normalize/package.nix b/pkgs/by-name/ff/ffmpeg-normalize/package.nix
> @@ -7,27 +7,36 @@
> [...]
>      [
>        colorlog
>        ffmpeg-progress-yield
> +      mutagen
>      ]
>      ++ [ ffmpeg ];
>  
> +  postPatch = with python3Packages; ''

maybe we could just use `pythonRelaxDeps` ?
