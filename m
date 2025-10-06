From: "Srylax" <Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lacy: init at 0.5.1
Date: Mon, 06 Oct 2025 06:37:35 +0000
Message-ID: <440869.rc2405055798@nixpkgs.nixlore.dev>
In-Reply-To: <440869.rc2404216930@nixpkgs.nixlore.dev>
References: <440869@nixpkgs.nixlore.dev> <440869.rc2404216930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440869#discussion_r2405055798
X-GitHub-Login: Srylax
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

updated to 0.5.1. Thanks for the review. It seems the version issue was fixed upstream
