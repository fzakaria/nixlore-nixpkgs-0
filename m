From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testrail-api: 1.13.3 -> 1.13.4
Date: Fri, 18 Jul 2025 19:47:26 +0000
Message-ID: <426271.rc2216819864@nixpkgs.nixlore.dev>
In-Reply-To: <426271.patch.e85893b80ade@nixpkgs.nixlore.dev>
References: <426271@nixpkgs.nixlore.dev> <426271.patch.e85893b80ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426271#discussion_r2216819864
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testrail-api/default.nix b/pkgs/development/python-modules/testrail-api/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "testrail-api";
> -  version = "1.13.3";
> +  version = "1.13.4";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
