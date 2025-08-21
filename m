From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.checksumdir: 1.2.0 -> 1.3.0
Date: Thu, 21 Aug 2025 20:13:18 +0000
Message-ID: <435422.rc2292041541@nixpkgs.nixlore.dev>
In-Reply-To: <435422.patch.07233a56c9ec@nixpkgs.nixlore.dev>
References: <435422@nixpkgs.nixlore.dev> <435422.patch.07233a56c9ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435422#discussion_r2292041541
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/checksumdir/default.nix b/pkgs/development/python-modules/checksumdir/default.nix
> @@ -8,16 +8,16 @@
>  
>  buildPythonPackage rec {
>    pname = "checksumdir";
> -  version = "1.2.0";
> +  version = "1.3.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.9";
```
