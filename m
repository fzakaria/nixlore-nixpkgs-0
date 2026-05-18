From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Mon, 18 May 2026 16:15:41 +0000
Message-ID: <521373.rc3260404046@nixpkgs.nixlore.dev>
In-Reply-To: <521373.patch.a0d82aa87667@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev> <521373.patch.a0d82aa87667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#discussion_r3260404046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
> @@ -47,10 +47,10 @@ buildPythonPackage rec {
>      description = "Utilities to facilitate the installation of Python packages";
>      homepage = "https://github.com/pypa/setuptools";
>      changelog = "https://setuptools.pypa.io/en/stable/history.html#v${
> -      lib.replaceStrings [ "." ] [ "-" ] version
> +      lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version

```suggestion
      lib.replaceString "." "-" finalAttrs.version
```
nit
