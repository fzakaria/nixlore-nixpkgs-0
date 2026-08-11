From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmatrix: init at 0.3.3
Date: Tue, 11 Aug 2026 18:59:47 +0000
Message-ID: <550652.rc3760873052@nixpkgs.nixlore.dev>
In-Reply-To: <550652.patch.0cc8218d8ff2@nixpkgs.nixlore.dev>
References: <550652@nixpkgs.nixlore.dev> <550652.patch.0cc8218d8ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550652#discussion_r3760873052
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmatrix/package.nix b/pkgs/by-name/rm/rmatrix/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  lib,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "rmatrix";
> +  version = "0.3.3";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```
This is the default for `rustPlatform.buildRustPackage`.
