From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: define main program
Date: Thu, 09 Oct 2025 18:51:59 +0000
Message-ID: <450325.rc2417689848@nixpkgs.nixlore.dev>
In-Reply-To: <450325.rc2417540120@nixpkgs.nixlore.dev>
References: <450325@nixpkgs.nixlore.dev> <450325.rc2417540120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450325#discussion_r2417689848
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -242,6 +243,7 @@ stdenv.mkDerivation (finalAttrs: {
>      pkgConfigModules = [ "libR" ];
>      platforms = platforms.all;
>  
> +

Haha, I didn't think I'd make a mistake in this one. I was wrong :)
