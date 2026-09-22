From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dask-glm: fixes
Date: Tue, 22 Sep 2026 18:17:52 +0000
Message-ID: <565343.rc4074918376@nixpkgs.nixlore.dev>
In-Reply-To: <565343.patch.0b326d2f44a7@nixpkgs.nixlore.dev>
References: <565343@nixpkgs.nixlore.dev> <565343.patch.0b326d2f44a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565343#discussion_r4074918376
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-glm/default.nix b/pkgs/development/python-modules/dask-glm/default.nix
> @@ -51,7 +54,12 @@ buildPythonPackage rec {
>    ]
>    ++ dask.optional-dependencies.array;
>  
> +  preCheck = ''

Can you add the error pls? (for context)
