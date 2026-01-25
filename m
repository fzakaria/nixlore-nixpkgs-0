From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dataframe: pin to 0.3.3.6
Date: Sun, 25 Jan 2026 13:11:32 +0000
Message-ID: <479504.rc2725503032@nixpkgs.nixlore.dev>
In-Reply-To: <479504.patch.ade72069e8cb@nixpkgs.nixlore.dev>
References: <479504@nixpkgs.nixlore.dev> <479504.patch.ade72069e8cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479504#discussion_r2725503032
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2069,6 +2053,14 @@ with haskellLib;
>    # https://github.com/obsidiansystems/database-id/issues/1
>    database-id-class = doJailbreak super.database-id-class;
>  
> +  dataframe-persistent = lib.pipe super.dataframe-persistent [
> +    doJailbreak # 2026-01-23: too string bounds on dataframe >= 0.4

```suggestion
    doJailbreak # 2026-01-23: too strict bounds on dataframe >= 0.4
```
