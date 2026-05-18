From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Mon, 18 May 2026 16:15:05 +0000
Message-ID: <521373.rc3260400616@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#discussion_r3260400616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools/81.nix b/pkgs/development/python-modules/setuptools/81.nix
> @@ -0,0 +1,56 @@
> [...]
> +    inherit distutils;
> +  };
> +
> +  meta = {
> +    description = "Utilities to facilitate the installation of Python packages";
> +    homepage = "https://github.com/pypa/setuptools";
> +    changelog = "https://setuptools.pypa.io/en/stable/history.html#v${
> +      lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version

```suggestion
      lib.replaceString "." "-" finalAttrs.version
```
nit
