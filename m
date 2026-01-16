From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tinygrad: 0.11.0 -> 0.12.0
Date: Fri, 16 Jan 2026 22:09:53 +0000
Message-ID: <479427.rc2700129981@nixpkgs.nixlore.dev>
In-Reply-To: <479427.rc2695683002@nixpkgs.nixlore.dev>
References: <479427@nixpkgs.nixlore.dev> <479427.rc2695683002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479427#discussion_r2700129981
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -17,35 +17,44 @@
> [...]
> +  boto3,
>    bottle,
>    capstone,
> -  clang,
> -  hexdump,
> -  hypothesis,
> -  jax,
> +  influxdb3-python,

yea, we should be splitting these further upstream into extra deps.
