From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Wed, 10 Sep 2025 22:49:20 +0000
Message-ID: <439723.rc2338073618@nixpkgs.nixlore.dev>
In-Reply-To: <439723.rc2338059875@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.rc2338059875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2338073618
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix b/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  termcolor,
> +  super-collections,
> +  mkdocs-test,
> +  mkdocs-material,
> +}:
> +
> +let
> +  mkdocs-macros-test = buildPythonPackage {

It's not like an actual package that is useful for people. I would see it just as some test fixtures. But I can move it to python packages if you want ?
