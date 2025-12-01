From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modrinth-app-unwrapped: 0.10.5 -> 0.10.23
Date: Mon, 01 Dec 2025 06:11:10 +0000
Message-ID: <466573.rc2575725749@nixpkgs.nixlore.dev>
In-Reply-To: <466573.rc2575444760@nixpkgs.nixlore.dev>
References: <466573@nixpkgs.nixlore.dev> <466573.rc2575444760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466573#discussion_r2575725749
X-GitHub-Login: Hythera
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

I still get the other one:
```sh
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-mett1Ui26kEU4EET99Six0lp7ojPBxmF+qNZTQOq1eE=
```
