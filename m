From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mango: 0.16.0 -> 0.16.1, swayfx-unwrapped: 0.5.3 -> 0.6, merge scenefx
Date: Sun, 16 Aug 2026 19:38:18 +0000
Message-ID: <552219.rc3792653517@nixpkgs.nixlore.dev>
In-Reply-To: <552219.patch.6aa71f997f2c@nixpkgs.nixlore.dev>
References: <552219@nixpkgs.nixlore.dev> <552219.patch.6aa71f997f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552219#discussion_r3792653517
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
> @@ -76,7 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      mainProgram = "mango";
>      description = "Lightweight and feature-rich Wayland compositor based on dwl";
> -    homepage = "https://mangowm.github.io";
> +    homepage = finalAttrs.src.meta.homepage;

Why change this from https://mangowm.github.io to https://github.com/mangowm/mango?
