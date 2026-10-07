From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus-prime-lite: fix downloads with new baseURL and UA
Date: Wed, 07 Oct 2026 12:31:40 +0000
Message-ID: <571297.rc4206896006@nixpkgs.nixlore.dev>
In-Reply-To: <571297.patch.d7146021e844@nixpkgs.nixlore.dev>
References: <571297@nixpkgs.nixlore.dev> <571297.patch.d7146021e844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571297#discussion_r4206896006
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
> @@ -157,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
>        kwohlfahrt
>        zainkergaye
>        doronbehar
> +      Mop-u

Add this in a 2nd commit, separate to the addition of your maintainer Nix attribute.
