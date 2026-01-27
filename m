From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymssql: 2.3.7 -> 2.3.11
Date: Tue, 27 Jan 2026 05:58:08 +0000
Message-ID: <468638.rc2730388137@nixpkgs.nixlore.dev>
In-Reply-To: <468638.patch.eb053efcd749@nixpkgs.nixlore.dev>
References: <468638@nixpkgs.nixlore.dev> <468638.patch.eb053efcd749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468638#discussion_r2730388137
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
> @@ -16,17 +16,16 @@
>  
>  buildPythonPackage rec {
>    pname = "pymssql";
> -  version = "2.3.7";
> +  version = "2.3.10";
>    pyproject = true;
>  
>    src = fetchPypi {

`fetchFromGitHub` is preferred
