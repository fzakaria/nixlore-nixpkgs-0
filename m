From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.flake8-import-order: fix src, license
Date: Sun, 14 Sep 2025 13:02:31 +0000
Message-ID: <442369.rc2347317474@nixpkgs.nixlore.dev>
In-Reply-To: <442369.patch.9b7b290696db@nixpkgs.nixlore.dev>
References: <442369@nixpkgs.nixlore.dev> <442369.patch.9b7b290696db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442369#discussion_r2347317474
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flake8-import-order/default.nix b/pkgs/development/python-modules/flake8-import-order/default.nix
> @@ -6,22 +6,23 @@
> [...]
>    pname = "flake8-import-order";
>    version = "0.19.2";
> -  format = "setuptools";
> -
> -  disabled = pythonOlder "3.7";
> +  pyproject = true;
>  
>    src = fetchPypi {

Let's `fetchFromGitHub` since they do publish tags there.
