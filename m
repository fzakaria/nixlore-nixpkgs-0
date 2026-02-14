From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: switch to finalAttrs pattern #1
Date: Sat, 14 Feb 2026 14:12:57 +0000
Message-ID: <481410.rc2807530613@nixpkgs.nixlore.dev>
In-Reply-To: <481410.patch.55599c0d98ce@nixpkgs.nixlore.dev>
References: <481410@nixpkgs.nixlore.dev> <481410.patch.55599c0d98ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481410#discussion_r2807530613
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abaddon/package.nix b/pkgs/by-name/ab/abaddon/package.nix
> @@ -74,11 +74,11 @@ stdenv.mkDerivation rec {
>  
>    desktopItems = [
>      (makeDesktopItem {
> -      name = pname;
> -      exec = pname;
> +      name = "abaddon";

Why can’t we use `finalAttrs.pname` here, isn’t it available in this context?
