From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdrdao: 1.2.5 -> 1.2.6
Date: Sun, 21 Dec 2025 15:40:20 +0000
Message-ID: <472764.rc2637904345@nixpkgs.nixlore.dev>
In-Reply-To: <472764.rc2637901735@nixpkgs.nixlore.dev>
References: <472764@nixpkgs.nixlore.dev> <472764.rc2637901735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472764#discussion_r2637904345
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdrdao/package.nix b/pkgs/by-name/cd/cdrdao/package.nix
> @@ -12,11 +13,13 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/cdrdao/cdrdao-${finalAttrs.version}.tar.bz2";
> -    hash = "sha256-0ZtnyFPF26JAavqrbNeI53817r5jTKxGeVKEd8e+AbY=";
> +  src = fetchFromGitHub {
> +    owner = "cdrdao";
> +    repo = "cdrdao";
> +    rev = "rel_1_2_6";

oop this should also be tag I think
