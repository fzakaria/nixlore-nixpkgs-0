From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.graphql-core: 3.2.13 -> 3.3.2; python3Packages.gql: 4.0.0 -> 4.4.0
Date: Fri, 27 Nov 2026 14:51:45 +0000
Message-ID: <592278.rc4720802645@nixpkgs.nixlore.dev>
In-Reply-To: <592278.rc4699969550@nixpkgs.nixlore.dev>
References: <592278@nixpkgs.nixlore.dev> <592278.rc4699969550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592278#discussion_r4720802645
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

I did! Unless I really misunderstood the assignment.

https://github.com/user-attachments/assets/c659f5b2-a833-42c3-a2ee-9ea85adff453
