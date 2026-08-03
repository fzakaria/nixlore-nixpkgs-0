From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dr14_tmeter: migrate to pyproject
Date: Mon, 03 Aug 2026 22:15:05 +0000
Message-ID: <522820.rc3708047164@nixpkgs.nixlore.dev>
In-Reply-To: <522820.patch.32e9c26f9242@nixpkgs.nixlore.dev>
References: <522820@nixpkgs.nixlore.dev> <522820.patch.32e9c26f9242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522820#discussion_r3708047164
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dr14_tmeter/package.nix b/pkgs/by-name/dr/dr14_tmeter/package.nix
> @@ -2,13 +2,17 @@
> [...]
> +  lame,
>  }:
>  
>  python3Packages.buildPythonApplication {
>    pname = "dr14_tmeter";
>    version = "1.0.16-unstable-2025-09-27";
> -  format = "setuptools";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
