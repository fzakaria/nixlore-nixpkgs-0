From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gilknocker: disable broken tests (python 3.14 fix)
Date: Wed, 14 Jan 2026 07:43:56 +0000
Message-ID: <479854.rc2689334625@nixpkgs.nixlore.dev>
In-Reply-To: <479854.patch.e10634f89b3b@nixpkgs.nixlore.dev>
References: <479854@nixpkgs.nixlore.dev> <479854.patch.e10634f89b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479854#discussion_r2689334625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gilknocker/default.nix b/pkgs/development/python-modules/gilknocker/default.nix
> @@ -54,6 +56,24 @@ buildPythonPackage rec {
>      pytest-rerunfailures
>    ];
>  
> +  enabledTestPaths = [
> +    # skip the benchmarks as they can segfault

and waste compute
