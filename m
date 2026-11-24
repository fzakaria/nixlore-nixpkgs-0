From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openpyxl: add fixes, modernize and adopt
Date: Tue, 24 Nov 2026 23:33:55 +0000
Message-ID: <588837.rc4688021953@nixpkgs.nixlore.dev>
In-Reply-To: <588837.patch.54c6ba23d621@nixpkgs.nixlore.dev>
References: <588837@nixpkgs.nixlore.dev> <588837.patch.54c6ba23d621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588837#discussion_r4688021953
X-GitHub-Login: SuperSandro2000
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

The commit messages just says "add patches" but it should say what we are actually achieving here like: fix lxml 6.0 compatibility or failing tests or so.
