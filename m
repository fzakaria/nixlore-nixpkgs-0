From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cantools: 40.7.1 -> 41.0.0
Date: Thu, 13 Nov 2025 20:33:57 +0000
Message-ID: <461319.rc2524854333@nixpkgs.nixlore.dev>
In-Reply-To: <461319.patch.9838778447c2@nixpkgs.nixlore.dev>
References: <461319@nixpkgs.nixlore.dev> <461319.patch.9838778447c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461319#discussion_r2524854333
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cantools/default.nix b/pkgs/development/python-modules/cantools/default.nix
> @@ -19,14 +19,14 @@
>  
>  buildPythonPackage rec {
>    pname = "cantools";
> -  version = "40.7.1";
> +  version = "41.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
