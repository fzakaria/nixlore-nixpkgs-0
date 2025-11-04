From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.atproto: 0.0.62 -> 0.0.63
Date: Tue, 04 Nov 2025 05:15:34 +0000
Message-ID: <458328.rc2488720921@nixpkgs.nixlore.dev>
In-Reply-To: <458328.patch.a6d9f41c8218@nixpkgs.nixlore.dev>
References: <458328@nixpkgs.nixlore.dev> <458328.patch.a6d9f41c8218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458328#discussion_r2488720921
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atproto/default.nix b/pkgs/development/python-modules/atproto/default.nix
> @@ -27,15 +27,15 @@
>  
>  buildPythonPackage rec {
>    pname = "atproto";
> -  version = "0.0.62";
> +  version = "0.0.63";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
