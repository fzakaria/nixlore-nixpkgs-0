From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetex: add license
Date: Fri, 11 Sep 2026 01:50:21 +0000
Message-ID: <562051.rc3985227375@nixpkgs.nixlore.dev>
In-Reply-To: <562051.patch.4b87f6a6de32@nixpkgs.nixlore.dev>
References: <562051@nixpkgs.nixlore.dev> <562051.patch.4b87f6a6de32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562051#discussion_r3985227375
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetex/package.nix b/pkgs/by-name/te/tetex/package.nix
> @@ -91,5 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = [ ];
>      platforms = lib.platforms.unix;
>      hydraPlatforms = [ ];
> +    license = lib.licenses.gpl2Plus; # Bundles some GPL2+ dependencies; package itself is miscellaneously free

Maybe

```suggestion
    license = with lib.licenses; AND [ gpl2Plus free ]; # Bundles some GPL2+ dependencies; package itself is miscellaneously free
```
?
