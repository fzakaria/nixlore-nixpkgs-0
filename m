From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.willow: 1.11.0 -> 1.12.0
Date: Mon, 27 Oct 2025 21:41:03 +0000
Message-ID: <456216.rc2467153780@nixpkgs.nixlore.dev>
In-Reply-To: <456216.patch.e1dde2e62ad7@nixpkgs.nixlore.dev>
References: <456216@nixpkgs.nixlore.dev> <456216.patch.e1dde2e62ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456216#discussion_r2467153780
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "willow";
> -  version = "1.11.0";
> +  version = "1.12.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
