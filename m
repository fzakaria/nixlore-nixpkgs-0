From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 6.2.12 -> 15.1.0, add columnar
Date: Sat, 13 Dec 2025 22:07:56 +0000
Message-ID: <451922.rc2616557198@nixpkgs.nixlore.dev>
In-Reply-To: <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
References: <451922@nixpkgs.nixlore.dev> <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451922#discussion_r2616557198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/package.nix b/pkgs/by-name/ma/manticoresearch/package.nix
> @@ -120,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Easy to use open source fast database for search";
>      homepage = "https://manticoresearch.com";
>      changelog = "https://github.com/manticoresoftware/manticoresearch/releases/tag/${finalAttrs.version}";
> -    license = lib.licenses.gpl2;
> +    license = lib.licenses.gpl3;

Can we check if this is gpl3Plus or gpl3Only?
