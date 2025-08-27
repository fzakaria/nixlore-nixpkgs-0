From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.html-text: 0.6.2 -> 0.7.0
Date: Wed, 27 Aug 2025 22:52:55 +0000
Message-ID: <437653.rc2305490992@nixpkgs.nixlore.dev>
In-Reply-To: <437653.patch.ad3c20c39aea@nixpkgs.nixlore.dev>
References: <437653@nixpkgs.nixlore.dev> <437653.patch.ad3c20c39aea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437653#discussion_r2305490992
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/html-text/default.nix b/pkgs/development/python-modules/html-text/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "html-text";
> -  version = "0.6.2";
> +  version = "0.7.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
