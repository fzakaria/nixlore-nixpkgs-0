From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dataframe: pin to 0.3.3.6
Date: Tue, 27 Jan 2026 08:47:06 +0000
Message-ID: <479504.rc2730908079@nixpkgs.nixlore.dev>
In-Reply-To: <479504.rc2725502873@nixpkgs.nixlore.dev>
References: <479504@nixpkgs.nixlore.dev> <479504.rc2725502873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479504#discussion_r2730908079
X-GitHub-Login: maralorn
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

We have a script automatically extract a list of broken packages from CI and write them to the broken.yaml file. A team member runs it before merging the haskell-updates -> staging PR.
