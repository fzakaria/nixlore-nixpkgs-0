From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocrypt: 1.48 -> 1.49
Date: Wed, 06 Aug 2025 03:40:29 +0000
Message-ID: <430820.rc2255786114@nixpkgs.nixlore.dev>
In-Reply-To: <430820.patch.9a6df14a146d@nixpkgs.nixlore.dev>
References: <430820@nixpkgs.nixlore.dev> <430820.patch.9a6df14a146d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430820#discussion_r2255786114
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt/package.nix b/pkgs/by-name/pi/picocrypt/package.nix
> @@ -70,7 +70,7 @@ buildGoModule (finalAttrs: {
>      description = "Very small, very simple, yet very secure encryption tool, written in Go";
>      homepage = "https://github.com/Picocrypt/Picocrypt";
>      changelog = "https://github.com/Picocrypt/Picocrypt/blob/${finalAttrs.version}/Changelog.md";
> -    license = lib.licenses.gpl3Only;
> +    license = lib.licenses.gpl3Plus;

https://github.com/Picocrypt/Picocrypt/compare/1.49...898d3b7b5adc60697d27f35556786edc322d80a9

It seems changed again in https://github.com/Picocrypt/Picocrypt/commit/898d3b7b5adc60697d27f35556786edc322d80a9

When considering the version, it seems that classic gpl3 was used instead of gpl3Only and gpl3Plus in 1.4.9.
