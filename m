From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.flashinfer: 0.6.1 -> 0.6.4
Date: Sat, 07 Mar 2026 13:20:53 +0000
Message-ID: <495151.rc2899723791@nixpkgs.nixlore.dev>
In-Reply-To: <495151.patch.f54a1182d6c7@nixpkgs.nixlore.dev>
References: <495151@nixpkgs.nixlore.dev> <495151.patch.f54a1182d6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495151#discussion_r2899723791
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -83,7 +96,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } rec {
>  
>    build-system = [
>      cython
> -    fastrlock
> +    # fastrlock

```suggestion
```
