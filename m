From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tyro: 0.9.27 -> 0.9.28
Date: Wed, 27 Aug 2025 16:31:22 +0000
Message-ID: <437064.rc2304593177@nixpkgs.nixlore.dev>
In-Reply-To: <437064.rc2304584271@nixpkgs.nixlore.dev>
References: <437064@nixpkgs.nixlore.dev> <437064.rc2304584271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437064#discussion_r2304593177
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch b/pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch
> @@ -1,17 +1,17 @@
> [...]
> -index a629854..06014b1 100644
> +index 2332907..2eed5e9 100644
>  --- a/unsloth_zoo/__init__.py
>  +++ b/unsloth_zoo/__init__.py
> -@@ -17,8 +17,6 @@
> - __version__ = "2025.5.11"
> +@@ -64,8 +64,6 @@ pass
> +

`__version__` is no longer part of that chunk in the diff because the area being patched moved, `__version__` is not being removed from `__init__.py` in the post-patch source.
