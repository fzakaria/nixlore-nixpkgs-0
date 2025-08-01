From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymol: fix build
Date: Fri, 01 Aug 2025 03:54:11 +0000
Message-ID: <429447.rc2246841207@nixpkgs.nixlore.dev>
In-Reply-To: <429447.patch.b46ff3e4a747@nixpkgs.nixlore.dev>
References: <429447@nixpkgs.nixlore.dev> <429447.patch.b46ff3e4a747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429447#discussion_r2246841207
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pymol/package.nix b/pkgs/by-name/py/pymol/package.nix
> @@ -73,8 +94,8 @@ python3Packages.buildPythonApplication rec {
>      qt5.wrapQtAppsHook
>    ];
>  
> -  buildInputs = [
> -    python3Packages.numpy_1
> +  dependencies = [

Only put python dependencies in `dependencies`
