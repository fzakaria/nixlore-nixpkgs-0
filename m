From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyipv8: 3.0.2197-unstable-2025-07-29 -> 3.1; tribler: 8.2.3 -> 8.2.3-unstable-2025-10-14
Date: Mon, 27 Oct 2025 02:00:08 +0000
Message-ID: <444792.rc2464262666@nixpkgs.nixlore.dev>
In-Reply-To: <444792.rc2464152776@nixpkgs.nixlore.dev>
References: <444792@nixpkgs.nixlore.dev> <444792.rc2464152776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444792#discussion_r2464262666
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyipv8/default.nix b/pkgs/development/python-modules/pyipv8/default.nix
> @@ -15,16 +15,16 @@
> [...]
>  }:
>  
> -buildPythonPackage {
> +buildPythonPackage rec {
>    pname = "pyipv8";
> -  version = "3.0.2197-unstable-2025-07-29";
> +  version = "3.1";
>    format = "setuptools";

Sure, done
