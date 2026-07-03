From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dpcontracts: migrate to pyproject, enable __structuredAttrs
Date: Fri, 03 Jul 2026 13:41:33 +0000
Message-ID: <535264.rc3520219013@nixpkgs.nixlore.dev>
In-Reply-To: <535264.patch.e73b7d657ebd@nixpkgs.nixlore.dev>
References: <535264@nixpkgs.nixlore.dev> <535264.patch.e73b7d657ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535264#discussion_r3520219013
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dpcontracts/default.nix b/pkgs/development/python-modules/dpcontracts/default.nix
> @@ -2,12 +2,16 @@
> [...]
>    fetchFromGitHub,
> +  setuptools,
> +  pytestCheckHook,
>  }:
>  
>  buildPythonPackage {
>    pname = "dpcontracts";
>    version = "unstable-2018-11-20";

version should be `0-unstable-2018-11-20`.
