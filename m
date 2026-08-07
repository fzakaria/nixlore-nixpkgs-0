From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Fri, 07 Aug 2026 23:34:48 +0000
Message-ID: <550245.rc3739370230@nixpkgs.nixlore.dev>
In-Reply-To: <550245.rc3738631734@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.rc3738631734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r3739370230
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -87,8 +82,8 @@ in
>          using the {option}`services.esphome.environmentFile` option.
>        '';
>        example = {
> -        USERNAME = "reimu";
> -        PASSWORD = "gensokyo9";
> +        ESPHOME_USERNAME = "reimu";
> +        ESPHOME_PASSWORD = "gensokyo9";

I've added a few more appropriate environment variables, even though they could arguably live in their own options.
