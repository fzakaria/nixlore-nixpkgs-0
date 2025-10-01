From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aiounifi: 86 -> 87
Date: Wed, 01 Oct 2025 11:11:52 +0000
Message-ID: <444892.rc2394213872@nixpkgs.nixlore.dev>
In-Reply-To: <444892.patch.502f07641f0f@nixpkgs.nixlore.dev>
References: <444892@nixpkgs.nixlore.dev> <444892.patch.502f07641f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444892#discussion_r2394213872
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiounifi/default.nix b/pkgs/development/python-modules/aiounifi/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiounifi";
> -  version = "86";
> +  version = "87";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

```suggestion
  disabled = pythonOlder "3.13";
```
