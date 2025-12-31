From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskonaut-ng: init at 0.13.2
Date: Wed, 31 Dec 2025 04:08:25 +0000
Message-ID: <465532.rc2654771432@nixpkgs.nixlore.dev>
In-Reply-To: <465532@nixpkgs.nixlore.dev>
References: <465532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465532#discussion_r2654771432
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

I suggest keeping it `diskonaut-ng` everywhere, like your readme says instead of the previous `diskonaut` name.
