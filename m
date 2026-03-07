From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebox: 0.23.1 -> 0.24.0
Date: Sat, 07 Mar 2026 14:47:02 +0000
Message-ID: <496527.rc2899841273@nixpkgs.nixlore.dev>
In-Reply-To: <496527.rc2899405812@nixpkgs.nixlore.dev>
References: <496527@nixpkgs.nixlore.dev> <496527.rc2899405812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496527#discussion_r2899841273
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -102,7 +102,10 @@ buildGoModule {
>        patrickdag
>        tebriel
>      ];
> -    license = lib.licenses.agpl3Only;
> +    license = [
> +      lib.licenses.agpl3Only
> +      lib.licenses.mit
> +    ];

I would prefer to use `with` as little as possible, since it introduces very weird/unintuitive scoping behavior.
