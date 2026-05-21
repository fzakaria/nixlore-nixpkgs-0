From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anytype: 0.54.11 -> 0.55.5
Date: Thu, 21 May 2026 12:34:14 +0000
Message-ID: <520906.rc3281159064@nixpkgs.nixlore.dev>
In-Reply-To: <520906.patch.2684678b1ebb@nixpkgs.nixlore.dev>
References: <520906@nixpkgs.nixlore.dev> <520906.patch.2684678b1ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520906#discussion_r3281159064
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype-heart/package.nix b/pkgs/by-name/an/anytype-heart/package.nix
> @@ -59,16 +59,18 @@ buildGoModule (finalAttrs: {
> [...]
>    postInstall = ''
>      mv $out/bin/grpcserver $out/bin/anytypeHelper
> -    mkdir -p $out/lib
> -    cp -r dist/js/pb/* $out/lib
> -    cp -r dist/js/pb/* $out/lib
> +    mkdir -p $out/lib/protos
> +    # cp -r dist/js/pb/* $out/lib
> +    # cp -r dist/js/pb/* $out/lib

Ditto.
