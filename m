From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-sensor-proxy: 3.8 -> 3.9
Date: Sun, 12 Apr 2026 17:51:53 +0000
Message-ID: <509314.rc3069889074@nixpkgs.nixlore.dev>
In-Reply-To: <509314.rc3069861889@nixpkgs.nixlore.dev>
References: <509314@nixpkgs.nixlore.dev> <509314.rc3069861889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509314#discussion_r3069889074
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iio-sensor-proxy/package.nix b/pkgs/by-name/ii/iio-sensor-proxy/package.nix
> @@ -14,19 +13,18 @@
>    polkit,
>    udevCheckHook,
>    libssc,
> -  libqmi,

It's an unused argument.
