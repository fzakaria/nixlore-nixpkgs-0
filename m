From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2026-01-11 -> 0-unstable-2026-01-27
Date: Tue, 27 Jan 2026 16:23:13 +0000
Message-ID: <484368.rc2732825890@nixpkgs.nixlore.dev>
In-Reply-To: <484368.patch.8ca0cc9f4309@nixpkgs.nixlore.dev>
References: <484368@nixpkgs.nixlore.dev> <484368.patch.8ca0cc9f4309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484368#discussion_r2732825890
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -78,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
>      python3
>      qt6Packages.wrapQtAppsHook
>      libtommath
> +    simdjson

Shouldn't this go in buildInputs?
