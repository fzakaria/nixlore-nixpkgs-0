From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: Fix translationSupport feature flag
Date: Sun, 04 Jan 2026 20:16:13 +0000
Message-ID: <476920.rc2659902358@nixpkgs.nixlore.dev>
In-Reply-To: <476920.patch.b031240f6330@nixpkgs.nixlore.dev>
References: <476920@nixpkgs.nixlore.dev> <476920.patch.b031240f6330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476920#discussion_r2659902358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exaile/package.nix b/pkgs/by-name/ex/exaile/package.nix
> @@ -121,3 +120,9 @@ stdenv.mkDerivation rec {
>      platforms = lib.platforms.all;
>    };
>  }
> +// lib.optionalAttrs translationSupport {

Can we inline this, please?
