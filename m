From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.momepy: fix build
Date: Thu, 02 Apr 2026 08:21:43 +0000
Message-ID: <505937.rc3026618361@nixpkgs.nixlore.dev>
In-Reply-To: <505937.patch.b68b2ad03154@nixpkgs.nixlore.dev>
References: <505937@nixpkgs.nixlore.dev> <505937.patch.b68b2ad03154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505937#discussion_r3026618361
X-GitHub-Login: sikmir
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

Can we fetch https://github.com/pysal/momepy/commit/8ba41395a74b0c5a214fc600c7e4b2abd805aaf6.patch?
