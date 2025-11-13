From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycontrol4: remove async_timeout dependency
Date: Thu, 13 Nov 2025 03:27:15 +0000
Message-ID: <461126.rc2521154303@nixpkgs.nixlore.dev>
In-Reply-To: <461126.patch.6a9cb74b6152@nixpkgs.nixlore.dev>
References: <461126@nixpkgs.nixlore.dev> <461126.patch.6a9cb74b6152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461126#discussion_r2521154303
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycontrol4/asyncio-timeout.patch b/pkgs/development/python-modules/pycontrol4/asyncio-timeout.patch
> @@ -0,0 +1,341 @@
> [...]
> +    Use native asyncio.timeout from python stdlib
> +
> +    This drops the dependency on async_timeout and bumps the required Python
> +    version to 3.11, which is when asyncio.timeout was introduced.
> +
> +diff --git a/docs/account.html b/docs/account.html
> +index 33b80ce..c582466 100644
> +--- a/docs/account.html

Do we run doctests or can we shorten the vendored patch by not patching files in the docs directory?
