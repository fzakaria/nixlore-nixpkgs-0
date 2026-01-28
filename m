From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: iserv-proxy fixes for pkgsCross.ucrt64
Date: Wed, 28 Jan 2026 10:46:31 +0000
Message-ID: <479902.rc2736049832@nixpkgs.nixlore.dev>
In-Reply-To: <479902.rc2736017760@nixpkgs.nixlore.dev>
References: <479902@nixpkgs.nixlore.dev> <479902.rc2736017760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479902#discussion_r2736049832
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
> @@ -31,10 +31,10 @@ with haskellLib;
> [...]
>      ;
>  
> -  # https://github.com/fpco/streaming-commons/pull/84
> -  streaming-commons = appendPatch (fetchpatch {
> -    name = "fix-headers-case.patch";
> -    url = "https://github.com/fpco/streaming-commons/commit/6da611f63e9e862523ce6ee53262ddbc9681ae24.patch";
> -    sha256 = "sha256-giEQqXZfoiAvtCFohdgOoYna2Tnu5aSYAOUH8YVldi0=";
> -  }) super.streaming-commons;

Ah, https://github.com/NixOS/nixpkgs/pull/481185/changes/17a2ef318bce740bcb7a1fa64c88f3024ec06b5a says yes, so we should merge the other PR first and then rebase here.
