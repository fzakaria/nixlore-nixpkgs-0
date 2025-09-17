From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 1.2.4
Date: Wed, 17 Sep 2025 00:44:50 +0000
Message-ID: <434311.rc2353944040@nixpkgs.nixlore.dev>
In-Reply-To: <434311.patch.f7770ed60948@nixpkgs.nixlore.dev>
References: <434311@nixpkgs.nixlore.dev> <434311.patch.f7770ed60948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434311#discussion_r2353944040
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  libglvnd,
> +  libxkbcommon,
> +  enableWayland ? stdenv.hostPlatform.isLinux,
> +  versionCheckHook,
> +  wayland,
> +}:
> +
> +rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {

Why are you using `clangStdenv`?

Edit: checked other packages, I see now. resolving.
