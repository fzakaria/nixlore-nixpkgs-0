From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: refactor
Date: Wed, 12 Aug 2026 15:04:43 +0000
Message-ID: <551816.rc3767631994@nixpkgs.nixlore.dev>
In-Reply-To: <551816.patch.a9d8fec5e868@nixpkgs.nixlore.dev>
References: <551816@nixpkgs.nixlore.dev> <551816.patch.a9d8fec5e868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551816#discussion_r3767631994
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -79,13 +79,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "yosys";
> -  version = "0.67";
> +  version = "0.68";

```suggestion
  version = "0.68";
  
  __structuredAttrs = true;
  strictDeps = true;
```
