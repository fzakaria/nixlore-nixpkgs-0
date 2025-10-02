From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gsd: 4.0.0 -> 4.2.0
Date: Thu, 02 Oct 2025 01:24:10 +0000
Message-ID: <447691.rc2396400330@nixpkgs.nixlore.dev>
In-Reply-To: <447691.patch.7e795424a4d4@nixpkgs.nixlore.dev>
References: <447691@nixpkgs.nixlore.dev> <447691.patch.7e795424a4d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447691#discussion_r2396400330
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gsd/default.nix b/pkgs/development/python-modules/gsd/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "gsd";
> -  version = "4.0.0";
> +  version = "4.1.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

This needs to change to 3.11.

From the Changelog:
> Remove support for Python <3.11 following NEP29
