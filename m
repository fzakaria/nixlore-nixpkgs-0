From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-cognitiveservices: 13.7.0 -> 14.0.0
Date: Thu, 02 Oct 2025 11:49:37 +0000
Message-ID: <447967.rc2398498533@nixpkgs.nixlore.dev>
In-Reply-To: <447967.patch.c74243f200fa@nixpkgs.nixlore.dev>
References: <447967@nixpkgs.nixlore.dev> <447967.patch.c74243f200fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447967#discussion_r2398498533
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-cognitiveservices/default.nix b/pkgs/development/python-modules/azure-mgmt-cognitiveservices/default.nix
> @@ -12,15 +12,15 @@
>  
>  buildPythonPackage rec {
>    pname = "azure-mgmt-cognitiveservices";
> -  version = "13.7.0";
> +  version = "14.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
