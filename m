From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-land: patch for elm 0.19.2
Date: Mon, 14 Sep 2026 07:27:14 +0000
Message-ID: <558151.rc4003000801@nixpkgs.nixlore.dev>
In-Reply-To: <558151.rc4001113156@nixpkgs.nixlore.dev>
References: <558151@nixpkgs.nixlore.dev> <558151.rc4001113156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558151#discussion_r4003000801
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elm-land/package.nix b/pkgs/by-name/el/elm-land/package.nix
> @@ -37,6 +44,15 @@ buildNpmPackage rec {
>        ln -sf ${lib.getExe elmPackages.elm} node_modules/.bin/elm
>      '';
>  
> +  patches = [
> +    (fetchpatch {
> +      # TODO change to elm-land/elm-land once discord PR pre-flight process is complete
> +      url = "https://github.com/jerith666/elm-land/commit/f37535cd054323e3d05e0ff10bd1356f7a3ccd92.patch";

This one seems to be linking exact commit not PR. There is no way to rewrite content of that commit while keeping its hash.
