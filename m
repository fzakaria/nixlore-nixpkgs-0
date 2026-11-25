From: "colinxu2020" <colinxu2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openpyxl: add fixes, modernize and adopt
Date: Wed, 25 Nov 2026 07:24:12 +0000
Message-ID: <588837.rc4691649347@nixpkgs.nixlore.dev>
In-Reply-To: <588837.rc4688021953@nixpkgs.nixlore.dev>
References: <588837@nixpkgs.nixlore.dev> <588837.rc4688021953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588837#discussion_r4691649347
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openpyxl/default.nix b/pkgs/development/python-modules/openpyxl/default.nix
> @@ -38,9 +38,9 @@ buildPythonPackage rec {
>      "-Wignore::DeprecationWarning"
>    ];
>  
> -  disabledTests = [
> -    # lxml 6.0
> -    "test_iterparse"
> +  patches = [

thx, fixed
