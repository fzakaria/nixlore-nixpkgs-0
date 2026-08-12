From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuigreet: 0.9.1 -> 0.11.0, switch to GitHub org
Date: Wed, 12 Aug 2026 14:57:42 +0000
Message-ID: <548163.rc3767578521@nixpkgs.nixlore.dev>
In-Reply-To: <548163.patch.7041f844e23e@nixpkgs.nixlore.dev>
References: <548163@nixpkgs.nixlore.dev> <548163.patch.7041f844e23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548163#discussion_r3767578521
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuigreet/package.nix b/pkgs/by-name/tu/tuigreet/package.nix
> @@ -33,10 +33,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    meta = {
>      description = "Graphical console greeter for greetd";
> -    homepage = "https://github.com/apognu/tuigreet";
> -    changelog = "https://github.com/apognu/tuigreet/releases/tag/${finalAttrs.version}";
> +    homepage = "https://github.com/tuigreet/tuigreet";
> +    changelog = "https://github.com/tuigreet/tuigreet/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/tuigreet/tuigreet/releases/tag/${finalAttrs.src.tag}";
```
