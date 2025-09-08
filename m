From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ssdp: 1.3.0 -> 1.3.1
Date: Mon, 08 Sep 2025 20:53:43 +0000
Message-ID: <441112.rc2331360128@nixpkgs.nixlore.dev>
In-Reply-To: <441112.patch.0af0553e890a@nixpkgs.nixlore.dev>
References: <441112@nixpkgs.nixlore.dev> <441112.patch.0af0553e890a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441112#discussion_r2331360128
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssdp/default.nix b/pkgs/development/python-modules/ssdp/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "ssdp";
> -  version = "1.3.0";
> +  version = "1.3.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
