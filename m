From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Mon, 15 Jun 2026 10:05:44 +0000
Message-ID: <531887.rc3412615845@nixpkgs.nixlore.dev>
In-Reply-To: <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3412615845
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart/package.nix b/pkgs/by-name/st/stalwart/package.nix
> @@ -194,13 +200,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      license = [
>        lib.licenses.agpl3Only
>      ]
>      ++ lib.optionals stalwartEnterprise [
>        {
> -        fullName = "Stalwart Enterprise License 1.0 (SELv1) Agreement";
> +        fullName = "Stalwart Enterprise License 2.0 (SELv2) Agreement";
>          url = "https://github.com/stalwartlabs/stalwart/blob/main/LICENSES/LicenseRef-SEL.txt";

I would also use `finalAttrs.src.tag` instead of `main` here, in case the license file changes in future versions
