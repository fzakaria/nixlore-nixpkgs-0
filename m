From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 05 Oct 2025 01:19:33 +0000
Message-ID: <446807.rc2404228870@nixpkgs.nixlore.dev>
In-Reply-To: <446807@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2404228870
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fortls/package.nix b/pkgs/by-name/fo/fortls/package.nix
> @@ -1,13 +1,10 @@
> [...]
> -  packaging,
>  }:
>  
> -buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {
>    pname = "fortls";
>    version = "3.2.2";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
