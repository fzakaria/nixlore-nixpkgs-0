From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] GNOME updates 2026-01-24
Date: Sun, 08 Feb 2026 16:35:39 +0000
Message-ID: <488388.rc2779491395@nixpkgs.nixlore.dev>
In-Reply-To: <488388.patch.77265fdc290f@nixpkgs.nixlore.dev>
References: <488388@nixpkgs.nixlore.dev> <488388.patch.77265fdc290f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488388#discussion_r2779491395
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gthumb/package.nix b/pkgs/by-name/gt/gthumb/package.nix
> @@ -34,11 +34,11 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gthumb";
> -  version = "3.12.8.1";
> +  version = "3.12.9";

Github bot complains because original commit changed versions from 3.12.8.*2* -> 3.12.9
I needed to resolve the merge conflict, because current version in release-25.11 is 3.12.8.*1*. 

Do I need to change something in this PR? Like name the commit differently or something? Or is it fine like this?
