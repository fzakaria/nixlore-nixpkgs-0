From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: fix homepages [5/10]
Date: Tue, 29 Sep 2026 10:59:12 +0000
Message-ID: <566993.rc4132626566@nixpkgs.nixlore.dev>
In-Reply-To: <566993.rc4114731553@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev> <566993.rc4114731553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993#discussion_r4132626566
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quattrocento-sans/package.nix b/pkgs/by-name/qu/quattrocento-sans/package.nix
> @@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
>    '';
>  
>    meta = {
> -    homepage = "http://www.impallari.com/quattrocentosans/";
> +    homepage = "https://fonts.google.com/specimen/Quattrocento+Sans";

A bunch of Impallari's fonts are on GitHub, but not these two.
