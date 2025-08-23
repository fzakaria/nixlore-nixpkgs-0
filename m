From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: refactor icon theme derivations
Date: Sat, 23 Aug 2025 14:47:13 +0000
Message-ID: <433107.rc2296118448@nixpkgs.nixlore.dev>
In-Reply-To: <433107@nixpkgs.nixlore.dev>
References: <433107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433107#discussion_r2296118448
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carla/package.nix b/pkgs/by-name/ca/carla/package.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
>      with python3Packages;
>      [
>        rdflib
> -      pyliblo3

This doesn't belong in this PR.
