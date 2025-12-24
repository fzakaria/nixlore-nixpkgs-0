From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 24 Dec 2025 01:11:45 +0000
Message-ID: <453904.rc2644542555@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.cfecdd91ff95@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.cfecdd91ff95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2644542555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3328,6 +3328,19 @@ with pkgs;
> [...]
> +  fetch-deno-deps-scripts = {
> +    deno =
> +      (callPackage ../build-support/deno/fetch-deno-deps/scripts/deno/default.nix { })
> +      .fetch-deno-deps-scripts;
> +    rust =
> +      (callPackage
> +        ../build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor/default.nix
> +        { }

```suggestion
      (callPackage ../build-support/deno/fetch-deno-deps/scripts/deno { })
      .fetch-deno-deps-scripts;
    rust =
      (callPackage
        ../build-support/deno/fetch-deno-deps/scripts/rust/file-structure-transformer-vendor
        { }
```
