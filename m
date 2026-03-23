From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.weasel: 0.4.3 -> 1.0.0
Date: Mon, 23 Mar 2026 01:20:11 +0000
Message-ID: <502242.rc2972424101@nixpkgs.nixlore.dev>
In-Reply-To: <502242.patch.f1dc23578e99@nixpkgs.nixlore.dev>
References: <502242@nixpkgs.nixlore.dev> <502242.patch.f1dc23578e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502242#discussion_r2972424101
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
> @@ -57,25 +68,41 @@ buildPythonPackage rec {
>      wasabi
>    ];
>  
> +  pythonImportsCheck = [ "thinc" ];
> +
>    nativeCheckInputs = [
> +    coverage

```suggestion
```
https://github.com/NixOS/nixpkgs/pull/502372
