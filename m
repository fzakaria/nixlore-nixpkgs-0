From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Sun, 05 Jul 2026 20:57:57 +0000
Message-ID: <533961.rc3525622636@nixpkgs.nixlore.dev>
In-Reply-To: <533961.patch.8e1cec30c70b@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev> <533961.patch.8e1cec30c70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#discussion_r3525622636
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qelectrotech/package.nix b/pkgs/by-name/qe/qelectrotech/package.nix
> @@ -65,16 +67,16 @@ stdenv.mkDerivation rec {
> [...]
> +    cp -r ../elements $out/share/qelectrotech
> +    cp -r ../titleblocks $out/share/qelectrotech
> +    cp -r ../lang $out/share/qelectrotech
> +    cp -r ../examples $out/share/qelectrotech
>  
>      mkdir -p $out/share/icons/hicolor
> -    cp -r ico $out/share/icons/hicolor
> +    cp -r ../ico $out/share/icons/hicolor

Don't these changes belong to the 2nd commit?
