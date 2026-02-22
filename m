From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: update description
Date: Sun, 22 Feb 2026 20:59:10 +0000
Message-ID: <493087.rc2838501040@nixpkgs.nixlore.dev>
In-Reply-To: <493087.patch.c779e24375c9@nixpkgs.nixlore.dev>
References: <493087@nixpkgs.nixlore.dev> <493087.patch.c779e24375c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493087#discussion_r2838501040
X-GitHub-Login: Hythera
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

```suggestion
    description = "Free I2C, MicroWire and SPI EEPROM/Flash chip programmer tool for CH341A device";
```
A lowercase P is probably more appropriate here. Though it is called `CH341A/CH347 Programmer` online so either is fine probably.
