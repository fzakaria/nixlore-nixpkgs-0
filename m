From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stemming: migrate to pyproject
Date: Tue, 25 Aug 2026 18:56:32 +0000
Message-ID: <556235.rc3856242375@nixpkgs.nixlore.dev>
In-Reply-To: <556235.rc3849264468@nixpkgs.nixlore.dev>
References: <556235@nixpkgs.nixlore.dev> <556235.rc3849264468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556235#discussion_r3856242375
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stemming/default.nix b/pkgs/development/python-modules/stemming/default.nix
> @@ -2,25 +2,26 @@
> [...]
>    buildPythonPackage,
>    fetchFromGitHub,
> +  setuptools,
>  }:
> -let
> +buildPythonPackage {
>    pname = "stemming";
>    version = "1.0.1";

This is a good question, I dont have an answer but this is orthogonal to this change.
If you make a PR adding the unstable tag I would be happy to merge it.
