From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Sat, 13 Dec 2025 15:23:14 +0000
Message-ID: <444337.rc2616364336@nixpkgs.nixlore.dev>
In-Reply-To: <444337.patch.b5b7dd616506@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev> <444337.patch.b5b7dd616506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#discussion_r2616364336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
> @@ -70,6 +71,7 @@ let
>          libmicrohttpd
>          gnutls
>          libtasn1
> +        libtool

libtool should go to nativeBuildInputs
