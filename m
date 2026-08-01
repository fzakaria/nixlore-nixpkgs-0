From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Sat, 01 Aug 2026 07:26:21 +0000
Message-ID: <527753.rc3694998898@nixpkgs.nixlore.dev>
In-Reply-To: <527753.rc3694592146@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.rc3694592146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r3694998898
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installIconsHook/icon-install-hook.sh b/pkgs/by-name/in/installIconsHook/icon-install-hook.sh
> @@ -0,0 +1,342 @@
> [...]
> +  install -Dm444 "$location" "$path"
> +}
> +
> +installIconsHook() {
> +  echo "installIconsHook: Running..."
> +
> +  local -ra RASTER_SIZES=(
> +    "8x8"

https://gitlab.freedesktop.org/xdg/default-icon-theme/-/blob/master/index.theme?ref_type=heads

is the standard, effectively, which does not define 8x8
