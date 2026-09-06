From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gzdoom,uzdoom,zmusic: change dynamic linking to static
Date: Sun, 06 Sep 2026 23:05:48 +0000
Message-ID: <560575.rc3945544061@nixpkgs.nixlore.dev>
In-Reply-To: <560575.patch.c8b9ec2d7a60@nixpkgs.nixlore.dev>
References: <560575@nixpkgs.nixlore.dev> <560575.patch.c8b9ec2d7a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560575#discussion_r3945544061
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
> @@ -121,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        Gliczy
>        keenanweaver
> +      r4v3n6101

This also should be done in a separate commit, and thanks for wanting to co-maintain the package :)
