From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fastapi: 0.136.3 -> 0.139.0
Date: Thu, 09 Jul 2026 17:16:59 +0000
Message-ID: <538958.rc3553499689@nixpkgs.nixlore.dev>
In-Reply-To: <538958.patch.22ab7ac180af@nixpkgs.nixlore.dev>
References: <538958@nixpkgs.nixlore.dev> <538958.patch.22ab7ac180af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538958#discussion_r3553499689
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
> @@ -78,7 +80,7 @@ buildPythonPackage rec {
>      standard = [
>        fastapi-cli
>        # FIXME package fastar
> -      httpx
> +      httpx2

This is wrong! https://github.com/fastapi/fastapi/blob/0.139.0/pyproject.toml#L64
