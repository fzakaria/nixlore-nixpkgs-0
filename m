From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.graphql-core: 3.2.13 -> 3.3.2; python3Packages.gql: 4.0.0 -> 4.4.0
Date: Thu, 26 Nov 2026 15:04:03 +0000
Message-ID: <592278.rc4710162875@nixpkgs.nixlore.dev>
In-Reply-To: <592278.rc4699969550@nixpkgs.nixlore.dev>
References: <592278@nixpkgs.nixlore.dev> <592278.rc4699969550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592278#discussion_r4710162875
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
> @@ -2,38 +2,37 @@
> [...]
> -    substituteInPlace pyproject.toml \
> -      --replace-fail ', "setuptools>=59,<85"' ""
> -
>      # avoid big pytest-benchmark dependency
> -    substituteInPlace setup.cfg \
> -      --replace-fail "addopts = --benchmark-disable" ""
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "addopts = \"--benchmark-disable\"" ""

Thanks for catching this!
