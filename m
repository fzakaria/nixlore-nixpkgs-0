From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] catch2: drop
Date: Wed, 31 Dec 2025 15:28:46 +0000
Message-ID: <467748.rc2655552854@nixpkgs.nixlore.dev>
In-Reply-To: <467748.patch.efb99f0b3976@nixpkgs.nixlore.dev>
References: <467748@nixpkgs.nixlore.dev> <467748.patch.efb99f0b3976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467748#discussion_r2655552854
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catch2/package.nix b/pkgs/by-name/ca/catch2/package.nix
> @@ -3,30 +3,75 @@
> [...]
> +  python3,
> +  spdlog,
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "catch2";
> -  version = "2.13.10";
> +  version = "3.11.0";

```suggestion
  version = "3.12.0";
```
https://github.com/NixOS/nixpkgs/pull/474924
