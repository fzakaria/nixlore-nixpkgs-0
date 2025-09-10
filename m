From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytest-asyncio: fix python 3.10 build with backported asyncio runner
Date: Wed, 10 Sep 2025 16:41:33 +0000
Message-ID: <441246.rc2337316336@nixpkgs.nixlore.dev>
In-Reply-To: <441246.patch.a45b1f58a30b@nixpkgs.nixlore.dev>
References: <441246@nixpkgs.nixlore.dev> <441246.patch.a45b1f58a30b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441246#discussion_r2337316336
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
> @@ -24,9 +25,14 @@ buildPythonPackage rec {
>      "testout"
>    ];
>  
> -  build-system = [ setuptools-scm ];
> +  build-system = [
> +    setuptools-scm
> +  ];

No need to reformat this.
