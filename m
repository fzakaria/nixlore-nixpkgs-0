From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:07:21 +0000
Message-ID: <495715.rc2877343666@nixpkgs.nixlore.dev>
In-Reply-To: <495715.r3881558227@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.r3881558227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877343666
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aporetic-bin/package.nix b/pkgs/by-name/ap/aporetic-bin/package.nix
> @@ -1,8 +1,9 @@
>  {
> -  stdenvNoCC,
> -  lib,
>    fetchFromGitHub,
>    installFonts,
> +  lib,
> +  nix-update-script,
> +  stdenvNoCC,

Speaking of a cleanup, usually `lib` comes first, and then the builder (`stdenvNoCC`), and then the fetcher.
