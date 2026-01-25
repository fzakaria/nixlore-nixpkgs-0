From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dataframe: pin to 0.3.3.6
Date: Sun, 25 Jan 2026 13:11:17 +0000
Message-ID: <479504.rc2725502873@nixpkgs.nixlore.dev>
In-Reply-To: <479504.patch.ade72069e8cb@nixpkgs.nixlore.dev>
References: <479504@nixpkgs.nixlore.dev> <479504.patch.ade72069e8cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479504#discussion_r2725502873
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -788,6 +777,9 @@ with haskellLib;
>    hoodle-core = dontHaddock super.hoodle-core;
>    hsc3-db = dontHaddock super.hsc3-db;
>  
> +  # 2026-01-23: uses a version of base belonging to GHC 7
> +  linux-ptrace = markBroken super.linux-ptrace;
> +

This will be taken care of separately.

```suggestion
```
