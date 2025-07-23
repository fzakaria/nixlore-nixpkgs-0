From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ropr: init at 0.2.26-unstable-2025-07-20
Date: Wed, 23 Jul 2025 19:47:06 +0000
Message-ID: <426551.rc2226492416@nixpkgs.nixlore.dev>
In-Reply-To: <426551.patch.797e0cdfd1a9@nixpkgs.nixlore.dev>
References: <426551@nixpkgs.nixlore.dev> <426551.patch.797e0cdfd1a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426551#discussion_r2226492416
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ropr/package.nix b/pkgs/by-name/ro/ropr/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ropr";
> +  version = "0.2.26";

need to use unstable versioning scheme if you use rev
