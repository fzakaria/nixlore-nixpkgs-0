From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: fix allowBitmaps option with recent fontconfig versions
Date: Wed, 08 Oct 2025 15:20:27 +0000
Message-ID: <449715.rc2414234176@nixpkgs.nixlore.dev>
In-Reply-To: <449715.patch.e54d5525054d@nixpkgs.nixlore.dev>
References: <449715@nixpkgs.nixlore.dev> <449715.patch.e54d5525054d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449715#discussion_r2414234176
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -218,6 +218,10 @@ let
>          ${lib.optionalString (cfg.subpixel.lcdfilter != "default") (
>            replaceDefaultConfig "11-lcdfilter-default.conf" "11-lcdfilter-${cfg.subpixel.lcdfilter}.conf"
>          )}
> +

trailing whitespace, polish it with Nixfmt
