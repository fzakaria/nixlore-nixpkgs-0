From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyls-flake8: drop
Date: Sun, 30 Nov 2025 13:21:54 +0000
Message-ID: <466565.rc2573653293@nixpkgs.nixlore.dev>
In-Reply-To: <466565.patch.c858c3c29f1d@nixpkgs.nixlore.dev>
References: <466565@nixpkgs.nixlore.dev> <466565.patch.c858c3c29f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466565#discussion_r2573653293
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyls-flake8/default.nix b/pkgs/development/python-modules/pyls-flake8/default.nix
> @@ -1,34 +0,0 @@
> [...]
> -  version = "0.4.0";
> -  format = "setuptools";
> -  disabled = pythonOlder "3.6";
> -
> -  src = fetchFromGitHub {
> -    owner = "emanspeaks";
> -    repo = "pyls-flake8";
> -    rev = "v{version}";

Btw this is never corrected after https://github.com/NixOS/nixpkgs/pull/131241. It just happens to build because the hash didn't change.
