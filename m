From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] scipopt-gcg: 372 -> 372-unstable-2025-10-11, scipopt-scip: 9.2.3 -> 9.2.4, scipopt-papilo: 2.4.3 -> 2.4.4, scipopt-{soplex, ug, zimpl}: update scipVersion
Date: Sat, 25 Oct 2025 04:34:08 +0000
Message-ID: <455397.rc2462547258@nixpkgs.nixlore.dev>
In-Reply-To: <455397.patch.10d9aca702be@nixpkgs.nixlore.dev>
References: <455397@nixpkgs.nixlore.dev> <455397.patch.10d9aca702be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455397#discussion_r2462547258
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-gcg/package.nix b/pkgs/by-name/sc/scipopt-gcg/package.nix
> @@ -13,16 +13,16 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "scipopt-gcg";
> -  version = "372";
> +  version = "0-unstable-2025-10-11";

```suggestion
  version = "372-unstable-2025-10-11";
```
