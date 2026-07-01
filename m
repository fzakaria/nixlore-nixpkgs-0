From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Wed, 01 Jul 2026 21:14:33 +0000
Message-ID: <527753.rc3509073979@nixpkgs.nixlore.dev>
In-Reply-To: <527753.rc3508529618@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.rc3508529618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r3509073979
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installIconsHook/icon-install-hook.sh b/pkgs/by-name/in/installIconsHook/icon-install-hook.sh
> @@ -0,0 +1,194 @@
> [...]
> +  echo "installIconsHook: Running..."
> +
> +  local -ra RASTER_SIZES=(
> +    "8x8"
> +    "16x16"
> +    "32x32"
> +    "46x46"
> +    "64x64"

TBH do all those other sizes really matter? I can add them but I'm unsure of their benefit.
