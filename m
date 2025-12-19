From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgl: init at 0.17.0
Date: Fri, 19 Dec 2025 11:37:30 +0000
Message-ID: <469914.rc2634816022@nixpkgs.nixlore.dev>
In-Reply-To: <469914.patch.78d939d62468@nixpkgs.nixlore.dev>
References: <469914@nixpkgs.nixlore.dev> <469914.patch.78d939d62468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469914#discussion_r2634816022
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rg/rgl/package.nix b/pkgs/by-name/rg/rgl/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +rustPlatform.buildRustPackage rec {

Use `finalAttrs` here.

Reference: https://github.com/NixOS/nixpkgs/issues/315337
