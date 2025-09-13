From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subliminal: fix build, python3Packages.knowit: init at 0.5.11
Date: Sat, 13 Sep 2025 21:21:21 +0000
Message-ID: <437373.rc2346959633@nixpkgs.nixlore.dev>
In-Reply-To: <437373.patch.4c77cd417035@nixpkgs.nixlore.dev>
References: <437373@nixpkgs.nixlore.dev> <437373.patch.4c77cd417035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437373#discussion_r2346959633
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subliminal/default.nix b/pkgs/development/python-modules/subliminal/default.nix
> @@ -43,31 +49,39 @@ buildPythonPackage rec {
> [...]
> -    pytestCheckHook
> +    colorama
> +    mypy
> +    pypandoc
>      pytest-cov-stub
>      pytest-xdist
> -    mypy
> +    pytestCheckHook

Could you please minimize the diff and only add lines?
