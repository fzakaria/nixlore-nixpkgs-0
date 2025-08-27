From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: refactor icon theme derivations
Date: Wed, 27 Aug 2025 03:25:03 +0000
Message-ID: <433107.rc2302743242@nixpkgs.nixlore.dev>
In-Reply-To: <433107.patch.0103601bcd86@nixpkgs.nixlore.dev>
References: <433107@nixpkgs.nixlore.dev> <433107.patch.0103601bcd86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433107#discussion_r2302743242
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/oranchelo-icon-theme/package.nix b/pkgs/by-name/or/oranchelo-icon-theme/package.nix
> @@ -3,30 +3,33 @@
> [...]
>    gtk3,
> -  plasma5Packages,
> +  kdePackages,
>    hicolor-icon-theme,
>  }:
>  
> -stdenvNoCC.mkDerivation rec {
> +stdenvNoCC.mkDerivation (finalAttrs: {

Unrelated changes, refactoring can be separate commit.
