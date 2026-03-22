From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.logilab-common: 2.0.0 -> 2.1.0; several improvements
Date: Sun, 22 Mar 2026 02:06:49 +0000
Message-ID: <501991.rc2970671809@nixpkgs.nixlore.dev>
In-Reply-To: <501991.patch.986e88cbc225@nixpkgs.nixlore.dev>
References: <501991@nixpkgs.nixlore.dev> <501991.patch.986e88cbc225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501991#discussion_r2970671809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logilab/common.nix b/pkgs/development/python-modules/logilab/common.nix
> @@ -4,27 +4,22 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "logilab-common";
> -  version = "2.0.0";
> +  version = "2.1.0";
>    pyproject = true;
>  
>    src = fetchPypi {

Why not `fetchFromGitLab`?
