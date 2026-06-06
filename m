From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocities-deploy: init at 0.1.21
Date: Sat, 06 Jun 2026 01:37:48 +0000
Message-ID: <468347.rc3366263656@nixpkgs.nixlore.dev>
In-Reply-To: <468347.patch.66f668b418ec@nixpkgs.nixlore.dev>
References: <468347@nixpkgs.nixlore.dev> <468347.patch.66f668b418ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468347#discussion_r3366263656
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neocities-deploy/package.nix b/pkgs/by-name/ne/neocities-deploy/package.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "neocities-deploy";
> +  version = "0.1.21";

0.1.24 is out
