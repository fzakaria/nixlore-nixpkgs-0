From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lacy: init at 0.5.1
Date: Sun, 05 Oct 2025 00:21:19 +0000
Message-ID: <440869.rc2404216930@nixpkgs.nixlore.dev>
In-Reply-To: <440869.patch.a0bf33115e5b@nixpkgs.nixlore.dev>
References: <440869@nixpkgs.nixlore.dev> <440869.patch.a0bf33115e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440869#discussion_r2404216930
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lacy/package.nix b/pkgs/by-name/la/lacy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  nix-update-script,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "lacy";
> +  version = "0.3.0";

Latest version seems to be 0.5.1, the PR should be updated. Also running `lacy -V` reports 0.2.2, I hope that was an upstream bug that's been fixed since.
