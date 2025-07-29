From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydle: init at 1.1.0
Date: Tue, 29 Jul 2025 13:40:23 +0000
Message-ID: <429343.rc2239873319@nixpkgs.nixlore.dev>
In-Reply-To: <429343.patch.e964eef816de@nixpkgs.nixlore.dev>
References: <429343@nixpkgs.nixlore.dev> <429343.patch.e964eef816de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429343#discussion_r2239873319
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydle/default.nix b/pkgs/development/python-modules/pydle/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pytest-asyncio,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pydle";
> +  version = "1.1.0";
> +  pyproject = true;
> +

```suggestion
__darwinAllowLocalNetworking = true;
```
this may fix the darwin build failures
