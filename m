From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] taler-wallet-core: 1.3.1 -> 1.5.10
Date: Wed, 24 Jun 2026 07:45:45 +0000
Message-ID: <516556.rc3465405324@nixpkgs.nixlore.dev>
In-Reply-To: <516556.patch.528c27ab5b0a@nixpkgs.nixlore.dev>
References: <516556@nixpkgs.nixlore.dev> <516556.patch.528c27ab5b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516556#discussion_r3465405324
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
> @@ -40,32 +40,38 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "taler-wallet-core";
> -  version = "1.0.12";
> +  version = "1.5.10";

pr title says 1.3.1 but we are backporting from 1.0.12. I tried to access the site or clone it to see the changelog for this much of a version bump, but it is giving 503 error.

I suggest we don't do this backport.
