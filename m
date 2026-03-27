From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rioxarray: cleanup, skip failing tests
Date: Fri, 27 Mar 2026 08:40:05 +0000
Message-ID: <503900.rc2999691320@nixpkgs.nixlore.dev>
In-Reply-To: <503900.rc2999611678@nixpkgs.nixlore.dev>
References: <503900@nixpkgs.nixlore.dev> <503900.rc2999611678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503900#discussion_r2999691320
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rioxarray/default.nix b/pkgs/development/python-modules/rioxarray/default.nix
> @@ -49,6 +49,14 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTests = [
> +    # AssertionError: Arrays are not almost equal to 7 decimals
> +    # Error with variable __xarray_dataarray_variable__

Nope. I didn't take the time to do it. If you have a minute, please go ahead :)
