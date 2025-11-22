From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.timezonefinder: 8.0.0 -> 8.1.0
Date: Sat, 22 Nov 2025 22:57:55 +0000
Message-ID: <464127.rc2553408015@nixpkgs.nixlore.dev>
In-Reply-To: <464127.patch.ef50d867531e@nixpkgs.nixlore.dev>
References: <464127@nixpkgs.nixlore.dev> <464127.patch.ef50d867531e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464127#discussion_r2553408015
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

Please keep this alphabetically ordered.
