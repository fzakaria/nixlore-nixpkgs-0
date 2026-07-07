From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sneakerweb: init at 1.0.1
Date: Tue, 07 Jul 2026 17:45:00 +0000
Message-ID: <539297.rc3538537654@nixpkgs.nixlore.dev>
In-Reply-To: <539297.rc3538410169@nixpkgs.nixlore.dev>
References: <539297@nixpkgs.nixlore.dev> <539297.rc3538410169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539297#discussion_r3538537654
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/sneakerweb/package.nix b/pkgs/by-name/sn/sneakerweb/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromCodeberg,
> +  stdenv,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Fixed.
