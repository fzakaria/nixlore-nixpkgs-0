From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigeons: init 0.2.1
Date: Mon, 17 Aug 2026 23:46:06 +0000
Message-ID: <553734.rc3799623959@nixpkgs.nixlore.dev>
In-Reply-To: <553734.rc3799451201@nixpkgs.nixlore.dev>
References: <553734@nixpkgs.nixlore.dev> <553734.rc3799451201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553734#discussion_r3799623959
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigeons/package.nix b/pkgs/by-name/pi/pigeons/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {

I didn't see a `flake.nix` and assumed there was no nix in the repo, my bad :sweat_smile:
