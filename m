From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modrinth-app-unwrapped: 0.10.5 -> 0.10.23
Date: Mon, 01 Dec 2025 02:24:41 +0000
Message-ID: <466573.rc2575444760@nixpkgs.nixlore.dev>
In-Reply-To: <466573.patch.990c4a36dc9f@nixpkgs.nixlore.dev>
References: <466573@nixpkgs.nixlore.dev> <466573.patch.990c4a36dc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466573#discussion_r2575444760
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -75,7 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    pnpmDeps = pnpm.fetchDeps {
>      inherit (finalAttrs) pname version src;
>      fetcherVersion = 1;
> -    hash = "sha256-7iqXuIQPbP2p26vrWDjMoyZBPpbVQpigYAylhIg8+ZY=";
> +    hash = "sha256-mett1Ui26kEU4EET99Six0lp7ojPBxmF+qNZTQOq1eE=";

This hash is incorrect or this isn't a fod.
```suggestion
    hash = "sha256-LInum3T8Ldmg9DCKxZwr+F/u7OPJUTlkKS2q1HOcyl4=";
```
