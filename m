From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygeosphere-warnings: init at 0.1.2
Date: Mon, 10 Aug 2026 22:53:11 +0000
Message-ID: <551282.rc3754020136@nixpkgs.nixlore.dev>
In-Reply-To: <551282.patch.85e7c52630e5@nixpkgs.nixlore.dev>
References: <551282@nixpkgs.nixlore.dev> <551282.patch.85e7c52630e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551282#discussion_r3754020136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygeosphere-warnings/default.nix b/pkgs/development/python-modules/pygeosphere-warnings/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "pygeosphere-warnings";
> +  version = "0.1.2";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.12";
> +

```suggestion
```
We do not have those anymore
