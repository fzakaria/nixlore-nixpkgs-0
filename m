From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: 5.14.0 -> 5.15.1
Date: Mon, 09 Nov 2026 23:42:12 +0000
Message-ID: <585176.rc4519322658@nixpkgs.nixlore.dev>
In-Reply-To: <585176.rc4508601696@nixpkgs.nixlore.dev>
References: <585176@nixpkgs.nixlore.dev> <585176.rc4508601696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585176#discussion_r4519322658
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

You should at least add an in-line comment with the reason for using fetchPypi.
