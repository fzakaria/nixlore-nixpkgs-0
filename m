From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 05 Oct 2025 01:19:49 +0000
Message-ID: <446807.rc2404228959@nixpkgs.nixlore.dev>
In-Reply-To: <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev> <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2404228959
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fortran-language-server/package.nix b/pkgs/by-name/fo/fortran-language-server/package.nix
> @@ -1,10 +1,10 @@
> [...]
> +  python3Packages,
>  }:
>  
> -buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {
>    pname = "fortran-language-server";
>    version = "1.12.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
