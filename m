From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdscript-formatter: init at 0.14.0
Date: Sun, 28 Sep 2025 09:32:20 +0000
Message-ID: <445935.rc2385214216@nixpkgs.nixlore.dev>
In-Reply-To: <445935.patch.a60f412cc6d8@nixpkgs.nixlore.dev>
References: <445935@nixpkgs.nixlore.dev> <445935.patch.a60f412cc6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445935#discussion_r2385214216
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdscript-formatter/package.nix b/pkgs/by-name/gd/gdscript-formatter/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "gdscript-formatter";
> +  version = "0.9.1";

`0.10.0` is out and it should fix the hash mismatch since it now uses the upstream `tree-sitter-gdscript`, which doesn't have the directory conflict.
