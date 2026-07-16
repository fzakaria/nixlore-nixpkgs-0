From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fsnav: enable darwin support
Date: Thu, 16 Jul 2026 05:09:08 +0000
Message-ID: <542392.rc3592780219@nixpkgs.nixlore.dev>
In-Reply-To: <542392.patch.b20b61a5d801@nixpkgs.nixlore.dev>
References: <542392@nixpkgs.nixlore.dev> <542392.patch.b20b61a5d801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542392#discussion_r3592780219
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fsnav/package.nix b/pkgs/by-name/fs/fsnav/package.nix
> @@ -30,18 +30,18 @@ stdenv.mkDerivation rec {
>      freetype
>      libpng
>      libjpeg
> +  ]
> +  ++ (lib.optionals stdenv.hostPlatform.isLinux [

I would suggest moving this to the commit that adds support for darwin
