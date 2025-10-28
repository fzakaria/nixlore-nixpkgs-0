From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Tue, 28 Oct 2025 03:24:35 +0000
Message-ID: <456329.rc2467769334@nixpkgs.nixlore.dev>
In-Reply-To: <456329.rc2467747464@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.rc2467747464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2467769334
X-GitHub-Login: kyehn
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

Running $out/bin/paddlex requires the dependencies
