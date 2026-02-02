From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskonaut-ng: init at 0.13.2
Date: Mon, 02 Feb 2026 07:47:24 +0000
Message-ID: <465532.rc2752997008@nixpkgs.nixlore.dev>
In-Reply-To: <465532.rc2654771432@nixpkgs.nixlore.dev>
References: <465532@nixpkgs.nixlore.dev> <465532.rc2654771432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465532#discussion_r2752997008
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diskonaut/package.nix b/pkgs/by-name/di/diskonaut/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  stdenv,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "diskonaut";

You didn't do this. I think it's more appropriate to be known as - ng here than to try to replace the original. 

Also please follow the commit conventions (use git rebase)

as well as separate commit for adding yourself as a maintainer in nixpkgs.
