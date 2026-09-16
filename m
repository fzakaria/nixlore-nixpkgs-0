From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyright: 1.1.412 -> 1.1.414
Date: Wed, 16 Sep 2026 19:48:55 +0000
Message-ID: <563774.rc4030140253@nixpkgs.nixlore.dev>
In-Reply-To: <563774.patch.cab069695da7@nixpkgs.nixlore.dev>
References: <563774@nixpkgs.nixlore.dev> <563774.patch.cab069695da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563774#discussion_r4030140253
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyright/package.nix b/pkgs/by-name/py/pyright/package.nix
> @@ -1,87 +1,89 @@
> [...]
> +  testers,
>  }:
>  
> -let
> -  version = "1.1.412";
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pyright";
> +  version = "1.1.414";

```suggestion
  version = "1.1.414";
  
  __structuredAttrs = true;
  strictDeps = true;
```
