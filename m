From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] szurubooru: 2.5-unstable-2025-07-19 -> 2.5-unstable-2026-07-25
Date: Mon, 20 Jul 2026 23:11:59 +0000
Message-ID: <532402.rc3618139757@nixpkgs.nixlore.dev>
In-Reply-To: <532402@nixpkgs.nixlore.dev>
References: <532402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532402#discussion_r3618139757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/1_3.nix b/pkgs/development/python-modules/sqlalchemy/1_3.nix
> @@ -22,19 +22,18 @@
> [...]
>    pytest-xdist,
> -  pytestCheckHook,
>  }:
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "sqlalchemy";
> -  version = "1.3.24";
> +  version = "1.3.23";

What's wrong with version 1.3.24? Did you try fixing the hash mismatch instead?
