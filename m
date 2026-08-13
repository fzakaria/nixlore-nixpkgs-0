From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openroad: 26Q2 -> 26Q3
Date: Thu, 13 Aug 2026 22:51:21 +0000
Message-ID: <551828.rc3779692790@nixpkgs.nixlore.dev>
In-Reply-To: <551828.patch.770d66252b98@nixpkgs.nixlore.dev>
References: <551828@nixpkgs.nixlore.dev> <551828.patch.770d66252b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551828#discussion_r3779692790
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -43,14 +44,14 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "openroad";
> -  version = "26Q2";
> +  version = "26Q3";

```suggestion
  version = "26Q3";
  
  __structuredAttrs = true;
  strictDeps = true;
```
