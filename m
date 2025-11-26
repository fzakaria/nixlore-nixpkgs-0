From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uiprotect: 7.23.0 -> 7.28.0
Date: Wed, 26 Nov 2025 22:45:08 +0000
Message-ID: <464799.rc2566661430@nixpkgs.nixlore.dev>
In-Reply-To: <464799.patch.3b513a7ada9d@nixpkgs.nixlore.dev>
References: <464799@nixpkgs.nixlore.dev> <464799.patch.3b513a7ada9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464799#discussion_r2566661430
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
> @@ -40,7 +40,7 @@
>  
>  buildPythonPackage rec {
>    pname = "uiprotect";
> -  version = "7.23.0";
> +  version = "7.28.0";

```suggestion
  version = "7.29.0";
```
https://github.com/home-assistant/core/pull/157354
