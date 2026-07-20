From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: Remove explicit references to split outputs
Date: Mon, 20 Jul 2026 14:17:51 +0000
Message-ID: <543700.rc3614958526@nixpkgs.nixlore.dev>
In-Reply-To: <543700.rc3613522551@nixpkgs.nixlore.dev>
References: <543700@nixpkgs.nixlore.dev> <543700.rc3613522551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543700#discussion_r3614958526
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2088,7 +2088,7 @@ let
>  
>      RVowpalWabbit = old.RVowpalWabbit.overrideAttrs (attrs: {
>        configureFlags = [
> -        "--with-boost=${pkgs.boost.dev}"

Done
