From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unearth: 0.17.5 -> 0.18.0
Date: Mon, 13 Oct 2025 20:35:07 +0000
Message-ID: <451731.rc2427283692@nixpkgs.nixlore.dev>
In-Reply-To: <451731.patch.e6afbe2b03d6@nixpkgs.nixlore.dev>
References: <451731@nixpkgs.nixlore.dev> <451731.patch.e6afbe2b03d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451731#discussion_r2427283692
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unearth/default.nix b/pkgs/development/python-modules/unearth/default.nix
> @@ -16,14 +16,14 @@
>  
>  buildPythonPackage rec {
>    pname = "unearth";
> -  version = "0.17.5";
> +  version = "0.18.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
