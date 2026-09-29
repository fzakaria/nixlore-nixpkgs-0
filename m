From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nitrokey: 0.4.2 -> 0.5.0
Date: Tue, 29 Sep 2026 23:41:00 +0000
Message-ID: <568396.rc4139417870@nixpkgs.nixlore.dev>
In-Reply-To: <568396.rc4139211411@nixpkgs.nixlore.dev>
References: <568396@nixpkgs.nixlore.dev> <568396.rc4139211411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568396#discussion_r4139417870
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

I tried, but they are missing from the pypi-fetched sources. Should I switch to fetchFromGitHub?
