From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: build with gtk3, fix homepage
Date: Thu, 30 Jul 2026 11:24:28 +0000
Message-ID: <545943.rc3682268553@nixpkgs.nixlore.dev>
In-Reply-To: <545943.patch.61d2f3cad5db@nixpkgs.nixlore.dev>
References: <545943@nixpkgs.nixlore.dev> <545943.patch.61d2f3cad5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545943#discussion_r3682268553
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [
> -    gtk2-x11
> +    gtk3

```suggestion
    gtk3'
```
