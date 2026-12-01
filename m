From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hooky: 1.0.7 -> 1.0.10
Date: Tue, 01 Dec 2026 14:07:15 +0000
Message-ID: <591097.rc4755357095@nixpkgs.nixlore.dev>
In-Reply-To: <591097.patch.e22a8d04d728@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev> <591097.patch.e22a8d04d728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097#discussion_r4755357095
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
> @@ -72,6 +75,26 @@ haskell.lib.compose.justStaticExecutables (
>        maintainers = with lib.maintainers; [ brandonchinn178 ];
>        license = lib.licenses.bsd3;
>        mainProgram = "hooky";
> +    };
> +
> +  haskellPackagesForHooky = haskellPackages.extend (

```suggestion
  haskellPackagesForHooky = haskellPackages.override {
    overrides = final: prev: {
```
