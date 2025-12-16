From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fix missing python3Packages with those that live on pypi
Date: Tue, 16 Dec 2025 03:43:24 +0000
Message-ID: <471179.rc2621644610@nixpkgs.nixlore.dev>
In-Reply-To: <471179.patch.aa65a8070ca2@nixpkgs.nixlore.dev>
References: <471179@nixpkgs.nixlore.dev> <471179.patch.aa65a8070ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471179#discussion_r2621644610
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polling/default.nix b/pkgs/development/python-modules/polling/default.nix
> @@ -1,40 +1,38 @@
> [...]
>  
> -  pythonImportsCheck = [ "polling" ];
> -
> -  nativeCheckInputs = [
> +  propagatedBuildInputs = [
>      mock
> -    pytestCheckHook
> +    pytest

Why do we propagate pytest?
