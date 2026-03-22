From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 2.0.4 -> 2.2.2
Date: Sun, 22 Mar 2026 17:57:50 +0000
Message-ID: <498027.rc2971844769@nixpkgs.nixlore.dev>
In-Reply-To: <498027.patch.dc846d08f266@nixpkgs.nixlore.dev>
References: <498027@nixpkgs.nixlore.dev> <498027.patch.dc846d08f266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498027#discussion_r2971844769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
> @@ -38,15 +39,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      inherit (finalAttrs) src;
>      name = "${finalAttrs.pname}-npm-deps";
> -    hash = "sha256-pslV+UCFblp3gObCh+xDFNvYb/x3Eqz+Z9r+rC6gwXY=";
> +    hash = "sha256-6qLdSDuxd0YI/I1nDy1SAUMHZpj2EVP0w8vSi0xEWpU=";
>    };
>  
> -  composerRepository = php84.mkComposerRepository {
> +  composerRepository = php'.mkComposerRepository {

```suggestion
  composerRepository = php.mkComposerRepository {
```
