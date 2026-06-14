From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vidstab: migrate to pyproject
Date: Sun, 14 Jun 2026 22:48:17 +0000
Message-ID: <524162.rc3410383876@nixpkgs.nixlore.dev>
In-Reply-To: <524162.patch.c7ec3160b29d@nixpkgs.nixlore.dev>
References: <524162@nixpkgs.nixlore.dev> <524162.patch.c7ec3160b29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524162#discussion_r3410383876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vidstab/default.nix b/pkgs/development/python-modules/vidstab/default.nix
> @@ -7,19 +7,22 @@
> [...]
>  
> -  propagatedBuildInputs = [
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
>      numpy
>      pandas
>      imutils

Why not fetch from github to get tests?
