From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.labgrid: 25.0.1 -> 26.0
Date: Wed, 10 Jun 2026 13:23:20 +0000
Message-ID: <530356.rc3388648781@nixpkgs.nixlore.dev>
In-Reply-To: <530356.patch.0ee2c2c50c38@nixpkgs.nixlore.dev>
References: <530356@nixpkgs.nixlore.dev> <530356.patch.0ee2c2c50c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530356#discussion_r3388648781
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -26,39 +28,28 @@
>    requests,
>    setuptools,
>    setuptools-scm,
> +  util-linux,
>    xmodem,
>  }:
>  
>  buildPythonPackage rec {

Might be a good time to swap rec for finalAttrs
