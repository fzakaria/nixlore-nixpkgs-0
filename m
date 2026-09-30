From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nitrokey: 0.4.2 -> 0.5.0
Date: Wed, 30 Sep 2026 00:01:10 +0000
Message-ID: <568396.rc4139528111@nixpkgs.nixlore.dev>
In-Reply-To: <568396.rc4139211411@nixpkgs.nixlore.dev>
References: <568396@nixpkgs.nixlore.dev> <568396.rc4139211411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568396#discussion_r4139528111
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nitrokey/default.nix b/pkgs/development/python-modules/nitrokey/default.nix
> @@ -43,6 +44,12 @@ buildPythonPackage rec {
> [...]
> +  optional-dependencies = {
> +    ccid = [
> +      pyscard
> +    ];
> +  };
> +
>    # no tests
>    doCheck = false;

Done, via [make test](https://github.com/Nitrokey/nitrokey-sdk-py/blob/eca81dbfa37d43f0ca422b456895b338c6efcd68/Makefile#L52-L55) as per upstream [instructions](https://github.com/Nitrokey/nitrokey-sdk-py/blob/v0.5.0/README.md#development).
