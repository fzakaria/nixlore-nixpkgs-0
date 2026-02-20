From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: move icon to spec-compliant location
Date: Fri, 20 Feb 2026 12:32:30 +0000
Message-ID: <491957.rc2832988819@nixpkgs.nixlore.dev>
In-Reply-To: <491957.patch.b4bbeb8a9fdc@nixpkgs.nixlore.dev>
References: <491957@nixpkgs.nixlore.dev> <491957.patch.b4bbeb8a9fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491957#discussion_r2832988819
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ln -s "$out/${systemDir}/ut-bin" "$out/bin/ut1999"
>        ln -s "$out/${systemDir}/ucc-bin" "$out/bin/ut1999-ucc"
>  
> -      install -D "${./ut1999.svg}" "$out/share/pixmaps/ut1999.svg"
> +      install -D "${./ut1999.svg}" "$out/share/icons/hicolor/scalable/ut1999.svg"

In #428824 @Aleksanaa talks about `/share/icons/hicolor/scalable/apps/` - but here to icon goes directly into `.../scalable/` [other pull requests seem to also use the `apps` directory](https://github.com/NixOS/nixpkgs/pull/461945/changes)

Is that intentional?
