From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.fastmcp: update, fix
Date: Mon, 12 Jan 2026 17:44:47 +0000
Message-ID: <479412.rc2683271533@nixpkgs.nixlore.dev>
In-Reply-To: <479412.rc2683146672@nixpkgs.nixlore.dev>
References: <479412@nixpkgs.nixlore.dev> <479412.rc2683146672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479412#discussion_r2683271533
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -14,37 +14,45 @@
> [...]
> +  pytest-timeout,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "fastmcp";
> -  version = "2.12.5";
> +  version = "2.14.1";

Done :)
