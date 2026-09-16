From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: drop libgcrypt
Date: Wed, 16 Sep 2026 10:24:23 +0000
Message-ID: <563825.rc4024949978@nixpkgs.nixlore.dev>
In-Reply-To: <563825.rc4024869947@nixpkgs.nixlore.dev>
References: <563825@nixpkgs.nixlore.dev> <563825.rc4024869947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563825#discussion_r4024949978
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

i suspect it'll take more time/compute than gha gives you, but we'll see
