From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openeo: init at 0.43.0
Date: Tue, 12 Aug 2025 04:05:50 +0000
Message-ID: <432186.rc2268524449@nixpkgs.nixlore.dev>
In-Reply-To: <432186.patch.a25d8c548f15@nixpkgs.nixlore.dev>
References: <432186@nixpkgs.nixlore.dev> <432186.patch.a25d8c548f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432186#discussion_r2268524449
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openeo/default.nix b/pkgs/development/python-modules/openeo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  deprecated,
> +  xarray,
> +}:
> +buildPythonPackage rec {
> +  pname = "openeo";
> +  version = "0.43.0";
> +  pyproject = true;
> +  disabled = pythonAtLeast "3.13";

```suggestion
```
I doubt that's needed.
