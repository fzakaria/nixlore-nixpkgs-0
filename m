From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: 0.0.30 -> 0.0.35
Date: Tue, 24 Mar 2026 23:43:28 +0000
Message-ID: <502963.rc2984944555@nixpkgs.nixlore.dev>
In-Reply-To: <502963.patch.d2dcbe90b81f@nixpkgs.nixlore.dev>
References: <502963@nixpkgs.nixlore.dev> <502963.patch.d2dcbe90b81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502963#discussion_r2984944555
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
> @@ -3,75 +3,83 @@
> [...]
> -buildPythonPackage.override { stdenv = effectiveStdenv; } {
> +buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
>    pname = "xformers";
> -  inherit version;
> +  version = "0.0.35";
>    pyproject = true;
>  
> +  # src = /home/gaetan/temp/xformers;

```suggestion
```
