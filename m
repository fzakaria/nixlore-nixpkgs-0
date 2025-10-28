From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Tue, 28 Oct 2025 03:03:49 +0000
Message-ID: <456329.rc2467747464@nixpkgs.nixlore.dev>
In-Reply-To: <456329.patch.a8828b138d76@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.patch.a8828b138d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2467747464
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlex/default.nix b/pkgs/development/python-modules/paddlex/default.nix
> @@ -91,6 +88,8 @@ buildPythonPackage rec {
>      ujson
>      gputil
>      huggingface-hub
> +    modelscope
> +    aistudio-sdk

This makes paddlex unfree. Are we sure we want that?
