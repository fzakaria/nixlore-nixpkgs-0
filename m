From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: refactor icon theme derivations
Date: Wed, 27 Aug 2025 03:22:54 +0000
Message-ID: <433107.rc2302740653@nixpkgs.nixlore.dev>
In-Reply-To: <433107.patch.7eafc9a36bb3@nixpkgs.nixlore.dev>
References: <433107@nixpkgs.nixlore.dev> <433107.patch.7eafc9a36bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433107#discussion_r2302740653
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kora-icon-theme/package.nix b/pkgs/by-name/ko/kora-icon-theme/package.nix
> @@ -9,14 +9,14 @@
>    gitUpdater,
>  }:
>  
> -stdenvNoCC.mkDerivation rec {
> +stdenvNoCC.mkDerivation (finalAttrs: {

Completely unrelated changes. Remove
