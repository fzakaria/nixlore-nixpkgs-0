From: "neunenak" <neunenak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskonaut-ng: init at 0.13.2
Date: Fri, 27 Feb 2026 11:13:53 +0000
Message-ID: <465532.rc2863817881@nixpkgs.nixlore.dev>
In-Reply-To: <465532.rc2654771432@nixpkgs.nixlore.dev>
References: <465532@nixpkgs.nixlore.dev> <465532.rc2654771432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465532#discussion_r2863817881
X-GitHub-Login: neunenak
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

Adding myself as a maintainer in https://github.com/NixOS/nixpkgs/pull/494691
