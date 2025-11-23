From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Sun, 23 Nov 2025 23:51:15 +0000
Message-ID: <456329.rc2554419735@nixpkgs.nixlore.dev>
In-Reply-To: <456329.rc2554212669@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.rc2554212669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2554419735
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modelscope/default.nix b/pkgs/development/python-modules/modelscope/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  dependencies = [
> +    filelock
> +    requests
> +    setuptools
> +    tqdm
> +  ];
> +
> +  doCheck = false; # need network

Even if there are a few that are possible, running them is cumbersome and pointless.
