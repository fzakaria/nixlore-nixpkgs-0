From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gflanguages: switch to fetchFromGitHub
Date: Sat, 29 Aug 2026 02:54:39 +0000
Message-ID: <556948.rc3885291619@nixpkgs.nixlore.dev>
In-Reply-To: <556948.patch.fbc6d0dc6ae7@nixpkgs.nixlore.dev>
References: <556948@nixpkgs.nixlore.dev> <556948.patch.fbc6d0dc6ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556948#discussion_r3885291619
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gflanguages/default.nix b/pkgs/development/python-modules/gflanguages/default.nix
> @@ -52,12 +52,6 @@ buildPythonPackage (finalAttrs: {
>  
>    pythonImportsCheck = [ "gflanguages" ];
>  
> -  disabledTests = [

Are these tests fixed by switching to fetch from Github? (Were they failing because some files were missing in the PyPI tarballs but present in the Github sources?)

Or is this just an unrelated cleanup?
