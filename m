From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_36: init
Date: Thu, 19 Nov 2026 22:48:25 +0000
Message-ID: <590643.rc4636150856@nixpkgs.nixlore.dev>
In-Reply-To: <590643.patch.c5bfe184ee63@nixpkgs.nixlore.dev>
References: <590643@nixpkgs.nixlore.dev> <590643.patch.c5bfe184ee63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590643#discussion_r4636150856
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -205,17 +205,33 @@ lib.makeExtensible (
> [...]
> -            hash = "sha256-nWOxmBRHfjNO71DTno+Jky5V5pMBQT9TIgyjcp1rBaw=";
> +            rev = "4e458b037a4070d86ab7233a005f5a8824d5cc79";
> +            hash = "sha256-00Ct3RDRl3oRQFoxrOeGKz6x/7mXXWH8kzREp/VV+5c=";
>            };
>          in
>          (nixDependencies.callPackage ./modular/packages.nix {
> -          version = "2.36pre20261112_${lib.substring 0 8 src.rev}";
> +          version = "2.36pre20261119_${lib.substring 0 8 src.rev}";

2.37 bump is now merged. Maybe we can pick that up to avoid version confusion?
