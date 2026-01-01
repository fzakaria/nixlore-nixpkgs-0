From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.accuweather: 4.2.2 -> 5.0.0
Date: Thu, 01 Jan 2026 20:48:23 +0000
Message-ID: <475184.rc2656602022@nixpkgs.nixlore.dev>
In-Reply-To: <475184.patch.c8b6416c3243@nixpkgs.nixlore.dev>
References: <475184@nixpkgs.nixlore.dev> <475184.patch.c8b6416c3243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475184#discussion_r2656602022
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accuweather/default.nix b/pkgs/development/python-modules/accuweather/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "accuweather";
> -  version = "4.2.2";
> +  version = "5.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.12";

```suggestion
  disabled = pythonOlder "3.13";
```
