From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itgmania: add new package scope for themes, update to 1.2.1
Date: Thu, 26 Mar 2026 21:22:02 +0000
Message-ID: <501591.rc2997735154@nixpkgs.nixlore.dev>
In-Reply-To: <501591.patch.0179c4859ca0@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev> <501591.patch.0179c4859ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591#discussion_r2997735154
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix b/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix
> @@ -0,0 +1,31 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "zmod-simply-love";
> +  version = "5.7.0-june-unstable-2025-09-27";

Please update this to the latest zmod (currently [5.8.0-march-v3](https://github.com/zarzob/Simply-Love-SM5/releases/tag/5.8.0-march-v3)). Since itgmania 1.2.0 bundles SL 5.8.0, we definitely don't want to be using zmod based on that prior SL version.
