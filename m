From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: follow some GitHub redirects for `fetchFromGitHub`
Date: Sat, 30 May 2026 17:30:38 +0000
Message-ID: <526007.rc3329072422@nixpkgs.nixlore.dev>
In-Reply-To: <526007.r4395685392@nixpkgs.nixlore.dev>
References: <526007@nixpkgs.nixlore.dev> <526007.r4395685392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526007#discussion_r3329072422
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biff/package.nix b/pkgs/by-name/bi/biff/package.nix
> @@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    src = fetchFromGitHub {
>      owner = "BurntSushi";
> -    repo = "biff";
> +    repo = "bttf";

Same here. https://github.com/BurntSushi/bttf/commit/c9ccfe6b6099e05fe24088cbeaae059df2fb051a
