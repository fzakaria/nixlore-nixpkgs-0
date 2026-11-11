From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: 5.14.0 -> 5.15.1
Date: Wed, 11 Nov 2026 17:59:42 +0000
Message-ID: <585176.rc4541460593@nixpkgs.nixlore.dev>
In-Reply-To: <585176.rc4508601696@nixpkgs.nixlore.dev>
References: <585176@nixpkgs.nixlore.dev> <585176.rc4508601696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585176#discussion_r4541460593
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -21,41 +13,23 @@
> [...]
>  
> -  # Use GitHub because the PyPI source distribution excludes the test suite.
> -  src = fetchFromGitHub {
> -    owner = "pypdfium2-team";
> -    repo = "pypdfium2";
> -    tag = version;
> -    hash = "sha256-KnZkIbV1ke0tL+VdUOkHElZXVrJixNBBoD0fpLPHNbY=";
> +  src = fetchPypi {

The "at least" was referring to "if we can't use fetchFromGitHub."
