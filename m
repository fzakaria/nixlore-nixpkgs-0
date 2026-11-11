From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 19:26:45 +0000
Message-ID: <586342.rc4542338243@nixpkgs.nixlore.dev>
In-Reply-To: <586342.patch.fce58299082a@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.patch.fce58299082a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542338243
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -71,10 +92,41 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +        "math"
> +        "maths"
> +        "mathematics"
> +        "data"
> +      ];
> +    })
> +  ];
> +

I notice upstream's [.desktop file](https://github.com/veusz/veusz/blob/b637be1018a473fa829d097ce48b8164078dd365/support/veusz.desktop), IMO we should install that instead of building it again with `makeDesktopItem`.
