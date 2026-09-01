From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 01:20:10 +0000
Message-ID: <557896.rc3899888951@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.c82350cedd10@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.c82350cedd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3899888951
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mask/package.nix b/pkgs/by-name/ma/mask/package.nix
> @@ -37,11 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      python3
>      ruby
> -  ];
> -
> -  checkFlags = [
> -    # requires swift which currently fails to build
> -    "--skip=swift"
> +    swift

Not sure if this package is actually usable elsewhere but Linux / Darwin, but `platforms` is empty and it's a CLI tool, so in theory, it should work on BSDs etc.
