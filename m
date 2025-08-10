From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashplotlib: 2021-03-31 -> 0.6.5-unstable-2021-03-31
Date: Sun, 10 Aug 2025 11:59:06 +0000
Message-ID: <432496.rc2265251098@nixpkgs.nixlore.dev>
In-Reply-To: <432496.patch.65f8190bb4a0@nixpkgs.nixlore.dev>
References: <432496@nixpkgs.nixlore.dev> <432496.patch.65f8190bb4a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432496#discussion_r2265251098
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashplotlib/package.nix b/pkgs/by-name/ba/bashplotlib/package.nix
> @@ -1,32 +1,26 @@
> [...]
>  
> -python3Packages.buildPythonApplication {
> +python3Packages.buildPythonApplication rec {
>    pname = "bashplotlib";
> -  version = "2021-03-31";
> -  format = "pyproject";
> +  version = "0.6.5";
> +  format = "setuptools";

`format = "setuptools"` is the opposite of modernizing. `pyproject` is what the goal is, there were treewide PRs to change most of setuptools->pyproject in by-name already.
