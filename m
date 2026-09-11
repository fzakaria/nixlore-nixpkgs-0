From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetex: add license
Date: Fri, 11 Sep 2026 01:52:59 +0000
Message-ID: <562051.rc3985238797@nixpkgs.nixlore.dev>
In-Reply-To: <562051.rc3985227375@nixpkgs.nixlore.dev>
References: <562051@nixpkgs.nixlore.dev> <562051.rc3985227375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562051#discussion_r3985238797
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetex/package.nix b/pkgs/by-name/te/tetex/package.nix
> @@ -91,5 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = [ ];
>      platforms = lib.platforms.unix;
>      hydraPlatforms = [ ];
> +    license = lib.licenses.gpl2Plus; # Bundles some GPL2+ dependencies; package itself is miscellaneously free

I didn't love the idea of using `free` here because that doesn't get across the copyleft/other restrictions that the author's statement says might exist. But this package is just a mess so if you think that's better I'd be okay with that.

Edit: I guess `AND` gets that across... yeah I'll do that.
