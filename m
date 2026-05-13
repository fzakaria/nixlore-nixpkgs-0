From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype-cli: init at 0.3.1
Date: Wed, 13 May 2026 12:53:29 +0000
Message-ID: <516438.rc3234379949@nixpkgs.nixlore.dev>
In-Reply-To: <516438.rc3228855612@nixpkgs.nixlore.dev>
References: <516438@nixpkgs.nixlore.dev> <516438.rc3228855612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516438#discussion_r3234379949
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype-cli/package.nix b/pkgs/by-name/an/anytype-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  tantivy-go,
> +}:
> +buildGoModule (finalAttrs: {
> +  __structuredAttrs = true;

that came up in the initial [nix-vet](https://github.com/NixOS/nixpkgs-vet)  https://github.com/NixOS/nixpkgs/actions/runs/25314658872/job/74209408389


```
- Attribute `pkgs.anytype-cli` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/by-name/an/anytype-cli/package.nix.
```
