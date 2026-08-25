From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stemming: migrate to pyproject
Date: Tue, 25 Aug 2026 03:11:39 +0000
Message-ID: <556235.rc3849264468@nixpkgs.nixlore.dev>
In-Reply-To: <556235.patch.d43eb5656668@nixpkgs.nixlore.dev>
References: <556235@nixpkgs.nixlore.dev> <556235.patch.d43eb5656668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556235#discussion_r3849264468
X-GitHub-Login: ethancedwards8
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

should this be an unstable money?
