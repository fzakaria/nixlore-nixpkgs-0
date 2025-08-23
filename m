From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinx{ext-opengraph,-redirects} : switch to pyproject & flit-core to fix build
Date: Sat, 23 Aug 2025 09:56:42 +0000
Message-ID: <436106.rc2295621232@nixpkgs.nixlore.dev>
In-Reply-To: <436106.rc2295511812@nixpkgs.nixlore.dev>
References: <436106@nixpkgs.nixlore.dev> <436106.rc2295511812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436106#discussion_r2295621232
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxext-opengraph/default.nix b/pkgs/development/python-modules/sphinxext-opengraph/default.nix
> @@ -7,13 +7,13 @@
> [...]
> +  flit-core,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "sphinxext-opengraph";
>    version = "0.12.0";
> -  format = "setuptools";
> +  format = "pyproject";

Yeah, https://github.com/NixOS/nixpkgs/issues/387072 is a full thread of those things. Its not great...
