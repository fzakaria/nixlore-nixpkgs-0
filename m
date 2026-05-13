From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-secret-bridge: init at 0.1.0
Date: Wed, 13 May 2026 15:41:47 +0000
Message-ID: <519627.rc3235565562@nixpkgs.nixlore.dev>
In-Reply-To: <519627.patch.c438390efaf5@nixpkgs.nixlore.dev>
References: <519627@nixpkgs.nixlore.dev> <519627.patch.c438390efaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519627#discussion_r3235565562
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-secret-bridge/package.nix b/pkgs/by-name/ni/nix-secret-bridge/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  makeWrapper,
> +  sops,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
`rec` is no longer preferred; use `finalAttrs` instead. See #315337.
