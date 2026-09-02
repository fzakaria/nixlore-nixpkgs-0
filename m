From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] sweet-kde: init at 0-unstable-2025-04-25
Date: Wed, 02 Sep 2026 23:58:45 +0000
Message-ID: <559318.rc3919792823@nixpkgs.nixlore.dev>
In-Reply-To: <559318.r5096433832@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev> <559318.r5096433832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318#discussion_r3919792823
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/sweet-kde/package.nix b/pkgs/by-name/sk/sweet-kde/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "sweet-kde";
> +  version = "1.0.0";
> +__structuredAttrs = true;

Please run `nix fmt` to resolve the formatting/lint errors. Also, could you double-check the path under pkgs/by-name? The package doesn't seem to be in the expected directory structure (`pkgs/by-name/sw/sweet-kde`).
