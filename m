From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nodejs{,-slim}:_22_LTS_=E2=86=92_24_LTS?=
Date: Fri, 28 Nov 2025 10:48:37 +0000
Message-ID: <462407.rc2571242795@nixpkgs.nixlore.dev>
In-Reply-To: <462407.rc2547487929@nixpkgs.nixlore.dev>
References: <462407@nixpkgs.nixlore.dev> <462407.rc2547487929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462407#discussion_r2571242795
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3211,9 +3211,9 @@ with pkgs;
> [...]
>    nixnote2 = libsForQt5.callPackage ../applications/misc/nixnote2 { };
>  
> -  nodejs = nodejs_22;
> -  nodejs-slim = nodejs-slim_22;
> -  corepack = corepack_22;
> +  nodejs = nodejs_24;
> +  nodejs-slim = nodejs-slim_24;
> +  corepack = corepack_24;

https://github.com/NixOS/nixpkgs/pull/455502 has merged, you need to rebase
