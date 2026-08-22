From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umbriel, xdg-desktop-portal-umbriel, nixos/umbriel: init
Date: Sat, 22 Aug 2026 01:55:46 +0000
Message-ID: <555208.rc3834781714@nixpkgs.nixlore.dev>
In-Reply-To: <555208.rc3834574657@nixpkgs.nixlore.dev>
References: <555208@nixpkgs.nixlore.dev> <555208.rc3834574657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555208#discussion_r3834781714
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  xwayland-satellite,
> +  makeBinaryWrapper,
> +}:
> +stdenv.mkDerivation {
> +  pname = "umbriel";
> +  version = "0-unstable-2026-08-21";
> +
> +  strictDeps = true;

can't remove `strictDeps` as it's a CI check for all new packages to have it enabled now. Added to buildInputs and it works fine, good catch.
