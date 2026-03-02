From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] winePackages: Untangle, remove a lot of indirection
Date: Mon, 02 Mar 2026 15:53:07 +0000
Message-ID: <486997.rc2873209293@nixpkgs.nixlore.dev>
In-Reply-To: <486997.rc2869272494@nixpkgs.nixlore.dev>
References: <486997@nixpkgs.nixlore.dev> <486997.rc2869272494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486997#discussion_r2873209293
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
> @@ -38,99 +40,104 @@ let
> [...]
> +          perl
> +          python3
> +          gitMinimal
> +          ;
> +        pkgArches = [ pkgsi686Linux ];
> +        geckos = [ gecko32 ];
> +        mingwGccs = with pkgsCross; [ mingw32.buildPackages.gcc ];
> +        monos = [ mono ];

I was on my phone then, I can look more at the diff now. I'm just saying --- don't give the diff the benefit of the doubt :)
