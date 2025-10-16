From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-sat: update, more tests, pull from PyPI for r-ryantm updates
Date: Thu, 16 Oct 2025 07:49:44 +0000
Message-ID: <443368.rc2434922465@nixpkgs.nixlore.dev>
In-Reply-To: <443368.rc2434216145@nixpkgs.nixlore.dev>
References: <443368@nixpkgs.nixlore.dev> <443368.rc2434216145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443368#discussion_r2434922465
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
> @@ -1,40 +1,47 @@
> [...]
>    pypblib,
>    pytestCheckHook,
>  }:
>  buildPythonPackage rec {
>    pname = "python-sat";
> -  version = "0.1.8.dev20";
> +  version = "1.8.dev21";
>    format = "setuptools";

Done. I also changed the update to the newest version and used the upstream description in the metadata.
