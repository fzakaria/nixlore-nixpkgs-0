From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: build with gtk3, fix homepage
Date: Mon, 27 Jul 2026 12:39:54 +0000
Message-ID: <545943.rc3657133150@nixpkgs.nixlore.dev>
In-Reply-To: <545943.patch.61d2f3cad5db@nixpkgs.nixlore.dev>
References: <545943@nixpkgs.nixlore.dev> <545943.patch.61d2f3cad5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545943#discussion_r3657133150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
> @@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
>        extensible. GILDAS is written in Fortran-90, with a
>        few parts in C/C++ (mainly keyboard interaction,
>        plotting, widgets).'';
> -    homepage = "http://www.iram.fr/IRAMFR/GILDAS/gildas.html";
> +    homepage = "http://www.iram.fr/IRAMFR/GILDAS/";

```suggestion
    homepage = "https://www.iram.fr/IRAMFR/GILDAS/";
```
