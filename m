From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sun, 26 Oct 2025 02:31:04 +0000
Message-ID: <453792.rc2463163368@nixpkgs.nixlore.dev>
In-Reply-To: <453792@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2463163368
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dedupe-pyhacrf/default.nix b/pkgs/development/python-modules/dedupe-pyhacrf/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +buildPythonPackage {
> +  pname = "dedupe-pyhacrf";
> +  version = "0.2.8-unstable-2025-05-16";
> +  pyproject = true;
> +
> +  # NOTE: This is a fork of dirko/pyhacrf maintained by dedupeio
> +  # PyPI package name: pyhacrf-datamade

So pname and attribute name should be the same: https://nixos.org/manual/nixpkgs/stable/#contributing
