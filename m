From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redland-wayland: init at 0.1.0
Date: Thu, 02 Oct 2025 04:33:58 +0000
Message-ID: <447349.rc2396777775@nixpkgs.nixlore.dev>
In-Reply-To: <447349.patch.983ae777414d@nixpkgs.nixlore.dev>
References: <447349@nixpkgs.nixlore.dev> <447349.patch.983ae777414d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447349#discussion_r2396777775
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redland-wayland/package.nix b/pkgs/by-name/re/redland-wayland/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  wayland,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

use finalAttrs
