From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.timezonefinder: 8.0.0 -> 8.1.0
Date: Sun, 23 Nov 2025 10:14:30 +0000
Message-ID: <464127.rc2553961042@nixpkgs.nixlore.dev>
In-Reply-To: <464127.rc2553408015@nixpkgs.nixlore.dev>
References: <464127@nixpkgs.nixlore.dev> <464127.rc2553408015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464127#discussion_r2553961042
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timezonefinder/default.nix b/pkgs/development/python-modules/timezonefinder/default.nix
> @@ -2,26 +2,27 @@
> [...]
>    h3,
> -  numba,
>    numpy,
> -  poetry-core,
> +  numba,
> +  pydantic,
>    pytestCheckHook,
> -  setuptools,

> Well, I think that's opinionated. I ordered it based on the order it's used below.

As the maintainer of this package I want it keep it alphabetically ordered to be able to do it automatically with editors. If there is tooling in place that can do the ordering without manual interaction then will rethink about this.
