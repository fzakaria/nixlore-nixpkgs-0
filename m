From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: build from source
Date: Thu, 04 Dec 2025 20:12:29 +0000
Message-ID: <463880.rc2590431907@nixpkgs.nixlore.dev>
In-Reply-To: <463880.patch.d1d2ecbfe4e0@nixpkgs.nixlore.dev>
References: <463880@nixpkgs.nixlore.dev> <463880.patch.d1d2ecbfe4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463880#discussion_r2590431907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
> @@ -1,31 +1,79 @@
> [...]
> +  nodejs,
> +  versionCheckHook,
> +  makeBinaryWrapper,
> +  nix-update-script,
>  }:
>  let
>    version = "3.86.1";
>  in

```suggestion

```
