From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Wed, 01 Jul 2026 19:23:31 +0000
Message-ID: <527753.rc3508529618@nixpkgs.nixlore.dev>
In-Reply-To: <527753.patch.0d78c137dccc@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.patch.0d78c137dccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r3508529618
X-GitHub-Login: pancaek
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

```suggestion
    "64x64"
    "72x72"
```
EDIT: also 22x22, 24x24, 36x36

we also have hidpi icons in the hicolor theme that technically could be listed as well but in practice I've never seen a package that actually provides hidpi icons distinct from simply the larger size.
