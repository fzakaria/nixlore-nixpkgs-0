From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crlite: init at 1.0.45-unstable-2026-11-30
Date: Fri, 13 Nov 2026 17:55:03 +0000
Message-ID: <580602.rc4566772396@nixpkgs.nixlore.dev>
In-Reply-To: <580602.rc4566366227@nixpkgs.nixlore.dev>
References: <580602@nixpkgs.nixlore.dev> <580602.rc4566366227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580602#discussion_r4566772396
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

I could also name this `"crlite"`, rewrite this to use `stdenv.mkDerivation`, and then build both the Rust and Golang helpers in the same derivation(?).
I also like `"crlite-create-cascade"`, but then we'd probably want to rename the installed binary to match.
