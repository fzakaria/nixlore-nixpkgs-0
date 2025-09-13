From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subliminal: fix build, python3Packages.knowit: init at 0.5.11
Date: Sat, 13 Sep 2025 21:23:28 +0000
Message-ID: <437373.rc2346960783@nixpkgs.nixlore.dev>
In-Reply-To: <437373.patch.4c77cd417035@nixpkgs.nixlore.dev>
References: <437373@nixpkgs.nixlore.dev> <437373.patch.4c77cd417035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437373#discussion_r2346960783
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subliminal/default.nix b/pkgs/development/python-modules/subliminal/default.nix
> @@ -9,17 +9,23 @@
> [...]
> +  knowit,
> +  platformdirs,
> +  pypandoc,
>    pysubs2,
>    rarfile,
>    requests,
> -  platformdirs,
> -  setuptools,

I personally recommend dividing the inputs of a package to categories with Nix comments:
```
# build-system
...
# dependencies
...
# tests
```
