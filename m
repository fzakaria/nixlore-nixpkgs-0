From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.altair: 5.5.0 -> 6.0.0
Date: Thu, 08 Jan 2026 05:03:18 +0000
Message-ID: <477968.rc2670873444@nixpkgs.nixlore.dev>
In-Reply-To: <477968.rc2670855345@nixpkgs.nixlore.dev>
References: <477968@nixpkgs.nixlore.dev> <477968.rc2670855345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477968#discussion_r2670873444
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
> @@ -72,13 +70,15 @@ buildPythonPackage rec {
> [...]
> +    "tests/vegalite/v6/test_api.py"
>      # avoid updating files and dependency on black
>      "tests/test_toplevel.py"
>      # require vl-convert package
>      "tests/utils/test_compiler.py"
>    ];
>  
> +  __darwinAllowLocalNetworking = true;

I'm going to remove it for now since I think I've disabled all of the network-access tests.
