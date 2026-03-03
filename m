From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:10:46 +0000
Message-ID: <495715.rc2877363210@nixpkgs.nixlore.dev>
In-Reply-To: <495715.patch.a30f38070ee6@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.patch.a30f38070ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877363210
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amiri/package.nix b/pkgs/by-name/am/amiri/package.nix
> @@ -1,16 +1,17 @@
>  {
> -  lib,
> -  stdenvNoCC,
>    fetchzip,
>    installFonts,
> +  lib,
> +  nix-update-script,
> +  stdenvNoCC,

The same comments apply here too.
