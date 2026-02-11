From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.flet: fix build
Date: Wed, 11 Feb 2026 06:10:55 +0000
Message-ID: <489062.rc2791578460@nixpkgs.nixlore.dev>
In-Reply-To: <489062.patch.d6f5353ebdff@nixpkgs.nixlore.dev>
References: <489062@nixpkgs.nixlore.dev> <489062.patch.d6f5353ebdff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489062#discussion_r2791578460
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
> @@ -28,9 +34,15 @@ buildPythonPackage rec {
>  
>    sourceRoot = "${src.name}/sdk/python/packages/flet";
>  
> -  build-system = [ poetry-core ];
> +  build-system = [
> +    poetry-core
> +    setuptools

We need both?
