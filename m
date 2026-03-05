From: "GNUqb114514" <GNUqb114514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.foundrytools: init at 0.1.5
Date: Thu, 05 Mar 2026 23:19:17 +0000
Message-ID: <483275.rc2892875480@nixpkgs.nixlore.dev>
In-Reply-To: <483275.rc2843366955@nixpkgs.nixlore.dev>
References: <483275@nixpkgs.nixlore.dev> <483275.rc2843366955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483275#discussion_r2892875480
X-GitHub-Login: GNUqb114514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/foundrytools/default.nix b/pkgs/development/python-modules/foundrytools/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    defcon
> +    dehinter
> +    fonttools
> +    ttfautohint-py
> +    ufo-extractor
> +    ufo2ft
> +    ufolib2
> +  ];

This package seems not to contain any tests, which causes `pytest` to exit with code 5 and therefore abort building.
