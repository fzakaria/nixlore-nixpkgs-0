From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-playwright: 0.7.1 -> 0.7.2
Date: Mon, 24 Nov 2025 20:43:52 +0000
Message-ID: <463854.rc2557673561@nixpkgs.nixlore.dev>
In-Reply-To: <463854.patch.7865b142d914@nixpkgs.nixlore.dev>
References: <463854@nixpkgs.nixlore.dev> <463854.patch.7865b142d914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463854#discussion_r2557673561
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-playwright/default.nix b/pkgs/development/python-modules/pytest-playwright/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pytest-playwright";
> -  version = "0.7.1";
> +  version = "0.7.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.10";
```
