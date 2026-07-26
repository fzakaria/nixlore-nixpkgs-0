From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependencies, set mainProgram, add pillow-jxl-plugin
Date: Sun, 26 Jul 2026 21:56:51 +0000
Message-ID: <543307.rc3653524067@nixpkgs.nixlore.dev>
In-Reply-To: <543307.rc3651109060@nixpkgs.nixlore.dev>
References: <543307@nixpkgs.nixlore.dev> <543307.rc3651109060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543307#discussion_r3653524067
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  numpy,
> +  py3exiv2,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pillow-jpegxl-plugin";
> +  version = "1.3.8";
> +  pyproject = true;

https://github.com/NixOS/nixpkgs/blob/782936aede316b96833143354089ecb3d86dc952/pkgs/development/python-modules/pyluwen/default.nix
https://github.com/NixOS/nixpkgs/blob/782936aede316b96833143354089ecb3d86dc952/pkgs/development/python-modules/hypothesis/default.nix
