From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tzdata: 2025.2 -> 2025.3
Date: Mon, 12 Jan 2026 21:39:35 +0000
Message-ID: <479214.rc2683995697@nixpkgs.nixlore.dev>
In-Reply-To: <479214.rc2682681749@nixpkgs.nixlore.dev>
References: <479214@nixpkgs.nixlore.dev> <479214.rc2682681749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479214#discussion_r2683995697
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tzdata/default.nix b/pkgs/development/python-modules/tzdata/default.nix
> @@ -11,12 +11,12 @@
>  
>  buildPythonPackage rec {
>    pname = "tzdata";
> -  version = "2025.2";
> +  version = "2025.3";
>    format = "pyproject";

Nah, let's get [~all of them](https://github.com/NixOS/nixpkgs/pull/479499) instead.
