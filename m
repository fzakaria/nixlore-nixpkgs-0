From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.momepy: fix build
Date: Thu, 02 Apr 2026 08:51:16 +0000
Message-ID: <505937.rc3026753397@nixpkgs.nixlore.dev>
In-Reply-To: <505937.rc3026618361@nixpkgs.nixlore.dev>
References: <505937@nixpkgs.nixlore.dev> <505937.rc3026618361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505937#discussion_r3026753397
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/momepy/default.nix b/pkgs/development/python-modules/momepy/default.nix
> @@ -28,6 +28,11 @@ buildPythonPackage rec {
>      hash = "sha256-Og7W+35k9HIIEFGcDmsxggb1BT5cwnaMIi3HO3VRAX0=";
>    };
>  
> +  patches = [
> +    # see https://github.com/pysal/momepy/pull/733
> +    ./fix_test_elements.patch

I started by that of course, but it doesn't apply cleanly unfortunately (there was some code shuffling in the repo), hence the modified patch here.
