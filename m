From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-online: 24.04.13-2 -> 25.04.8-1
Date: Sat, 21 Feb 2026 05:26:06 +0000
Message-ID: <471360.rc2835852967@nixpkgs.nixlore.dev>
In-Reply-To: <471360.patch.e7bef76bc374@nixpkgs.nixlore.dev>
References: <471360@nixpkgs.nixlore.dev> <471360.patch.e7bef76bc374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471360#discussion_r2835852967
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
> @@ -66,22 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "--with-lokit-path=${libreoffice-collabora.src}/include"
>    ];
>  
> -  patches = [
> -    ./fix-file-server-regex.patch

This patch is still required
