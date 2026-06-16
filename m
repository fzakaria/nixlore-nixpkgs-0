From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Tue, 16 Jun 2026 12:30:07 +0000
Message-ID: <513484.rc3420682957@nixpkgs.nixlore.dev>
In-Reply-To: <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3420682957
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -369,7 +437,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.gimp.org/";
>      maintainers = with lib.maintainers; [ jtojnar ];
>      license = lib.licenses.gpl3Plus;
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
