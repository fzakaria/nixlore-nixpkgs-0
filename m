From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sunpy: 7.0.1 -> 7.0.2, unbreak; python3Packages.astropy-extension-helpers: merge into python3Packages.extension-helpers
Date: Thu, 16 Oct 2025 11:38:03 +0000
Message-ID: <451089.rc2435575903@nixpkgs.nixlore.dev>
In-Reply-To: <451089.patch.777bff68be6c@nixpkgs.nixlore.dev>
References: <451089@nixpkgs.nixlore.dev> <451089.patch.777bff68be6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451089#discussion_r2435575903
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extension-helpers/default.nix b/pkgs/development/python-modules/extension-helpers/default.nix
> @@ -17,7 +19,7 @@ buildPythonPackage rec {
>    version = "1.4.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.8";
> +  disabled = pythonOlder "3.10";

We don't have any Python older than that.
