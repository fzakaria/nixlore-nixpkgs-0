From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.efficient-apriori: init at 2.0.6
Date: Wed, 16 Sep 2026 10:54:50 +0000
Message-ID: <563786.rc4025205811@nixpkgs.nixlore.dev>
In-Reply-To: <563786.patch.649cf125b850@nixpkgs.nixlore.dev>
References: <563786@nixpkgs.nixlore.dev> <563786.patch.649cf125b850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563786#discussion_r4025205811
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/efficient-apriori/default.nix b/pkgs/development/python-modules/efficient-apriori/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "efficient-apriori";
> +  version = "2.0.6";

New packages are expected to have `__structuredAttrs = true;`
