From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Mon, 23 Mar 2026 19:25:14 +0000
Message-ID: <502031.rc2977109954@nixpkgs.nixlore.dev>
In-Reply-To: <502031.rc2976976857@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.rc2976976857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r2977109954
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
> @@ -3,53 +3,53 @@
> [...]
>      botocore
> -    dateparser
> -    matplotlib
> -    numpy
> -    pandas
>      prometheus-api-client
> -    pydantic
> +    pydantic_1

Mark it broken:
```nix
meta.broken = lib.versionAtLeast pydantic.version "2";
```
