From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: drop libgcrypt
Date: Wed, 16 Sep 2026 10:58:45 +0000
Message-ID: <563825.rc4025243448@nixpkgs.nixlore.dev>
In-Reply-To: <563825.rc4024869947@nixpkgs.nixlore.dev>
References: <563825@nixpkgs.nixlore.dev> <563825.rc4024869947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563825#discussion_r4025243448
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
> @@ -231,7 +230,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    propagatedBuildInputs = [
>      gnutls
> -    libgcrypt

Okay this isn't feasible, not even with the remote builders i happen to have access on. ~600 packages to compile from source, including heavy hitters such as firefox.

I built a subset (`lomiri.lomiri-indicator-network CuboCore.coretoppings pantheon.wingpanel  kdePackages.networkmanager-qt phosh tlp kdePackages.libqtdbusmock python314Packages.proton-vpn-api-core python314Packages.nmcli python314Packages.sdbus-networkmanager`), this should be good enough.
