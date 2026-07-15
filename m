From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: use packaged udis86, udis86: update
Date: Wed, 15 Jul 2026 21:55:06 +0000
Message-ID: <542362.rc3590995051@nixpkgs.nixlore.dev>
In-Reply-To: <542362.rc3590920606@nixpkgs.nixlore.dev>
References: <542362@nixpkgs.nixlore.dev> <542362.rc3590920606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542362#discussion_r3590995051
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udis86/package.nix b/pkgs/by-name/ud/udis86/package.nix
> @@ -2,30 +2,21 @@
> [...]
>  stdenv.mkDerivation {
>    pname = "udis86";
> -  version = "unstable-2014-12-25";
> +  version = "1.7.2-unstable-2022-10-13";
>  
>    src = fetchFromGitHub {
> -    owner = "vmt";
> +    owner = "canihavesomecoffee";

Hyprland uses it upstream https://github.com/andresilva/Hyprland/blob/23b37132a5d7c8bb314a2cc9a1328977bd2518d7/nix/overlays.nix#L116, also this fork supports python3 without patches
