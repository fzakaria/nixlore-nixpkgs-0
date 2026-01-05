From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: Fix translationSupport feature flag
Date: Mon, 05 Jan 2026 02:48:18 +0000
Message-ID: <476920.rc2660154844@nixpkgs.nixlore.dev>
In-Reply-To: <476920.rc2659902358@nixpkgs.nixlore.dev>
References: <476920@nixpkgs.nixlore.dev> <476920.rc2659902358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476920#discussion_r2660154844
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exaile/package.nix b/pkgs/by-name/ex/exaile/package.nix
> @@ -121,3 +120,9 @@ stdenv.mkDerivation rec {
>      platforms = lib.platforms.all;
>    };
>  }
> +// lib.optionalAttrs translationSupport {

That's `nix fmt`'s doing. Is there a workaround?
