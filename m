From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yalexs-ble: 3.2.6 -> 3.2.7
Date: Mon, 02 Mar 2026 23:10:45 +0000
Message-ID: <495917.rc2875158391@nixpkgs.nixlore.dev>
In-Reply-To: <495917.patch.14d897e15c6f@nixpkgs.nixlore.dev>
References: <495917@nixpkgs.nixlore.dev> <495917.patch.14d897e15c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495917#discussion_r2875158391
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yalexs-ble/default.nix b/pkgs/development/python-modules/yalexs-ble/default.nix
> @@ -16,21 +15,20 @@
> [...]
>  buildPythonPackage (finalAttrs: {
>    pname = "yalexs-ble";
> -  version = "3.2.6";
> +  version = "3.2.7";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "bdraco";

```suggestion
    owner = "Yale-Libs";
```
