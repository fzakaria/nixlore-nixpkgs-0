From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Thu, 11 Sep 2025 10:14:15 +0000
Message-ID: <439723.rc2339970426@nixpkgs.nixlore.dev>
In-Reply-To: <439723.rc2338061231@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.rc2338061231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2339970426
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix b/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  mkdocs-test,
> +  mkdocs-material,
> +}:
> +
> +let
> +  mkdocs-macros-test = buildPythonPackage {
> +    pname = "mkdocs-macros-test";
> +    version = "0-unstable-2020-12-08";

I've seen that but there is no git tag. But I guess I just use fetchPyPi then.
