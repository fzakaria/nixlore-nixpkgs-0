From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastparquet: 2024.11.0 -> 2025.12.0
Date: Thu, 18 Dec 2025 21:29:47 +0000
Message-ID: <471922.rc2632703734@nixpkgs.nixlore.dev>
In-Reply-To: <471922.patch.35d7dfad41e5@nixpkgs.nixlore.dev>
References: <471922@nixpkgs.nixlore.dev> <471922.patch.35d7dfad41e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471922#discussion_r2632703734
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "fastparquet";
> -  version = "2024.11.0";
> +  version = "2025.12.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
