From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polyline: 2.0.3 -> 2.0.4
Date: Thu, 04 Dec 2025 21:07:00 +0000
Message-ID: <467606.rc2590577904@nixpkgs.nixlore.dev>
In-Reply-To: <467606.patch.212dd2b7f0b6@nixpkgs.nixlore.dev>
References: <467606@nixpkgs.nixlore.dev> <467606.patch.212dd2b7f0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467606#discussion_r2590577904
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polyline/default.nix b/pkgs/development/python-modules/polyline/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "polyline";
> -  version = "2.0.3";
> +  version = "2.0.4";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
