From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-pvdrivers: drop
Date: Thu, 28 Aug 2025 23:16:31 +0000
Message-ID: <438007.rc2308753013@nixpkgs.nixlore.dev>
In-Reply-To: <438007.rc2308744329@nixpkgs.nixlore.dev>
References: <438007@nixpkgs.nixlore.dev> <438007.rc2308744329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438007#discussion_r2308753013
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/win-pvdrivers/package.nix b/pkgs/by-name/wi/win-pvdrivers/package.nix
> @@ -1,80 +1,56 @@
> [...]
> -  lib,
> -  stdenvNoCC,
> -  fetchurl,
> -}:
> +{ lib, fetchurl }:
>  
>  let
>    # Upstream versioned download links are broken

Holy compromised build servers batman. Yikes!!1!
