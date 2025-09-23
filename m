From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hpccm: 23.11.0 -> 25.3.0
Date: Tue, 23 Sep 2025 13:03:48 +0000
Message-ID: <439923.rc2372261811@nixpkgs.nixlore.dev>
In-Reply-To: <439923.rc2319936037@nixpkgs.nixlore.dev>
References: <439923@nixpkgs.nixlore.dev> <439923.rc2319936037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439923#discussion_r2372261811
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hpccm/default.nix b/pkgs/development/python-modules/hpccm/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "hpccm";
> -  version = "23.11.0";
> +  version = "25.3.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

This should be changed as part of the update, it's not an unrelated change.
