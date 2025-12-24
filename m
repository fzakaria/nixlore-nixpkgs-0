From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 24 Dec 2025 01:18:25 +0000
Message-ID: <453904.rc2644548466@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.bce85c3c54c9@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.bce85c3c54c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2644548466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix
> @@ -0,0 +1,50 @@
> +{
> +  lib,
> +  makeWrapper,
> +  stdenvNoCC,
> +  deno,
> +}:
> +let
> +  denoJson = builtins.fromJSON (builtins.readFile ./deno.json);

```suggestion
  denoJson = lib.importJSOn ./deno.json;
```
