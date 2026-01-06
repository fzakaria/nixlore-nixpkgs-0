From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.getjump: 2.8.0 -> 2.10.0
Date: Tue, 06 Jan 2026 19:52:31 +0000
Message-ID: <476528.rc2666100927@nixpkgs.nixlore.dev>
In-Reply-To: <476528.patch.14a3259748f7@nixpkgs.nixlore.dev>
References: <476528@nixpkgs.nixlore.dev> <476528.patch.14a3259748f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476528#discussion_r2666100927
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/getjump/default.nix b/pkgs/development/python-modules/getjump/default.nix
> @@ -13,14 +13,14 @@
>  
>  buildPythonPackage rec {
>    pname = "getjump";
> -  version = "2.8.0";
> +  version = "2.9.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
