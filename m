From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bottleneck: 1.5.0 -> 1.6.0
Date: Tue, 09 Sep 2025 20:31:13 +0000
Message-ID: <441372.rc2334702505@nixpkgs.nixlore.dev>
In-Reply-To: <441372.patch.a1579cc8f181@nixpkgs.nixlore.dev>
References: <441372@nixpkgs.nixlore.dev> <441372.patch.a1579cc8f181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441372#discussion_r2334702505
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bottleneck/default.nix b/pkgs/development/python-modules/bottleneck/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "bottleneck";
> -  version = "1.5.0";
> +  version = "1.6.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
