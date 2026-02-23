From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: update description
Date: Mon, 23 Feb 2026 08:44:55 +0000
Message-ID: <493087.rc2839656155@nixpkgs.nixlore.dev>
In-Reply-To: <493087.rc2838501040@nixpkgs.nixlore.dev>
References: <493087@nixpkgs.nixlore.dev> <493087.rc2838501040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493087#discussion_r2839656155
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      changelog = "https://github.com/bigbigmdm/IMSProg/releases/tag/v${finalAttrs.version}";
> -    description = "Free I2C EEPROM programmer tool for CH341A device";
> +    description = "Free I2C, MicroWire and SPI EEPROM/Flash chip Programmer tool for CH341A device";

@Hythera thank you for the suggestion, I applied it and squashed our commits together :)
