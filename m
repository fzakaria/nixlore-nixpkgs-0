From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crlite: init at 1.0.45-unstable-2026-11-30
Date: Fri, 13 Nov 2026 18:05:21 +0000
Message-ID: <580602.rc4566869802@nixpkgs.nixlore.dev>
In-Reply-To: <580602.rc4566366227@nixpkgs.nixlore.dev>
References: <580602@nixpkgs.nixlore.dev> <580602.rc4566366227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580602#discussion_r4566869802
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-create-cascade/package.nix b/pkgs/by-name/ru/rust-create-cascade/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "rust-create-cascade";

Because the golang helpers are mostly just for the OCI container image, I'll rename to `"crlite"` and just install both Rust helpers. We can go with the stdenv solution later if there's a use for the golang helpers.
