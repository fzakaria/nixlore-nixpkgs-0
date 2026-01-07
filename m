From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.py-improv-ble-client: 1.0.4 -> 2.0.1
Date: Wed, 07 Jan 2026 16:09:50 +0000
Message-ID: <470987.rc2669078244@nixpkgs.nixlore.dev>
In-Reply-To: <470987.patch.b81dd828edde@nixpkgs.nixlore.dev>
References: <470987@nixpkgs.nixlore.dev> <470987.patch.b81dd828edde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470987#discussion_r2669078244
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-improv-ble-client/default.nix b/pkgs/development/python-modules/py-improv-ble-client/default.nix
> @@ -4,28 +4,25 @@
> [...]
> -  pythonOlder,
>    setuptools,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "py-improv-ble-client";
> -  version = "1.0.4";
> +  version = "2.0.0";

```suggestion
  version = "2.0.1";
```
