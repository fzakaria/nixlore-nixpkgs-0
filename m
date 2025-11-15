From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.astropy: add optional dependency uncompresspy, reduce test dependencies
Date: Sat, 15 Nov 2025 21:43:57 +0000
Message-ID: <462040.rc2530182854@nixpkgs.nixlore.dev>
In-Reply-To: <462040.patch.8bc5341ba601@nixpkgs.nixlore.dev>
References: <462040@nixpkgs.nixlore.dev> <462040.patch.8bc5341ba601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462040#discussion_r2530182854
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -123,11 +125,16 @@ buildPythonPackage rec {
>    });
>  
>    nativeCheckInputs = [
> +    hypothesis

Damn I'm surprised I missed this in dda3145cbd38 !
