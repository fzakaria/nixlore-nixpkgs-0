From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamedig: init at 5.3.3-unstable-2026-11-16
Date: Thu, 04 Dec 2025 20:21:19 +0000
Message-ID: <467867.rc2590453898@nixpkgs.nixlore.dev>
In-Reply-To: <467867.patch.8020e663a509@nixpkgs.nixlore.dev>
References: <467867@nixpkgs.nixlore.dev> <467867.patch.8020e663a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467867#discussion_r2590453898
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamedig/package.nix b/pkgs/by-name/ga/gamedig/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildNpmPackage (finalAttrs: {
> +  pname = "gamedig";
> +  version = "5.3.2";

use unstable versioning scheme if you're going to use rev
