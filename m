From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabularis: 0.9.2 -> 0.17.0
Date: Wed, 29 Jul 2026 18:08:27 +0000
Message-ID: <547123.rc3676920494@nixpkgs.nixlore.dev>
In-Reply-To: <547123.patch.fe00e0239594@nixpkgs.nixlore.dev>
References: <547123@nixpkgs.nixlore.dev> <547123.patch.fe00e0239594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547123#discussion_r3676920494
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
> @@ -13,39 +13,45 @@
> [...]
>  }:
>  let
>    pnpm = pnpm_10;
>  in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "tabularis";
> -  version = "0.9.12";
> +  version = "0.17.0";

```suggestion
  version = "0.17.0";
  __structuredAttrs = true;
```
