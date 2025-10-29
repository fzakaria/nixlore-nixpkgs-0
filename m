From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torch: 2.8.0 -> 2.9.0
Date: Wed, 29 Oct 2025 22:27:41 +0000
Message-ID: <456704.rc2475770148@nixpkgs.nixlore.dev>
In-Reply-To: <456704.patch.32569d349ae4@nixpkgs.nixlore.dev>
References: <456704@nixpkgs.nixlore.dev> <456704.patch.32569d349ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456704#discussion_r2475770148
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -304,19 +304,6 @@ buildPythonPackage.override { inherit stdenv; } rec {
> [...]
> -      url = "https://github.com/pytorch/pytorch/commit/231c72240d80091f099c95e326d3600cba866eee.patch";
> -      hash = "sha256-BBCjxzz2TUkx4nXRyRILA82kMwyb/4+C3eOtYqf5dhk=";
> -    })
> -
> -    # Fixes GCC-14 compatibility on ARM
> -    # Adapted from https://github.com/pytorch/pytorch/pull/157867
> -    # TODO: remove at the next release
> -    ./gcc-14-arm-compat.path

remove patch from repo
