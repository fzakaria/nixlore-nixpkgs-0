From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openspec: 1.4.1 -> 1.7.0
Date: Thu, 30 Jul 2026 21:14:25 +0000
Message-ID: <545699.rc3686287547@nixpkgs.nixlore.dev>
In-Reply-To: <545699.patch.e4cda1086938@nixpkgs.nixlore.dev>
References: <545699@nixpkgs.nixlore.dev> <545699.patch.e4cda1086938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545699#discussion_r3686287547
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openspec/package.nix b/pkgs/by-name/op/openspec/package.nix
> @@ -13,26 +13,27 @@
>  
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "openspec";
> -  version = "1.4.1";
> +  version = "1.7.0";
> +  __structuredAttrs = true;

```suggestion
  __structuredAttrs = true;
  strictDeps
```
Sorry, I didn't notice it was `mkDerivation`. `strictDeps` is not enabled by default.
