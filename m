From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] winePackages: Untangle, remove a lot of indirection
Date: Mon, 02 Mar 2026 11:42:13 +0000
Message-ID: <486997.rc2871972518@nixpkgs.nixlore.dev>
In-Reply-To: <486997.rc2869272494@nixpkgs.nixlore.dev>
References: <486997@nixpkgs.nixlore.dev> <486997.rc2869272494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486997#discussion_r2871972518
X-GitHub-Login: 7c6f434c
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

This is not an answer to whether this line makes sense to you now that I asked about it specifically, and whether my guess makes sense!
