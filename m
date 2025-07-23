From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gstools: 1.6.1 -> 1.7.0
Date: Wed, 23 Jul 2025 16:53:04 +0000
Message-ID: <426988.rc2226160226@nixpkgs.nixlore.dev>
In-Reply-To: <426988.rc2226152347@nixpkgs.nixlore.dev>
References: <426988@nixpkgs.nixlore.dev> <426988.rc2226152347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426988#discussion_r2226160226
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gstools-cython/default.nix b/pkgs/development/python-modules/gstools-cython/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "gstools-cython";
> +  version = "1.1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "GeoStat-Framework";
> +    repo = "GSTools-Cython";
> +    rev = "v${version}";

Some habits are hard to break. Fixed.
