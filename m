From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gephipy: init at 0.0.2
Date: Sun, 26 Apr 2026 20:12:55 +0000
Message-ID: <501711.rc3144092747@nixpkgs.nixlore.dev>
In-Reply-To: <501711.patch.7d3d9514ffea@nixpkgs.nixlore.dev>
References: <501711@nixpkgs.nixlore.dev> <501711.patch.7d3d9514ffea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501711#discussion_r3144092747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gephipy/default.nix b/pkgs/development/python-modules/gephipy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "gephipy";
> +  version = "0.0.2";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = finalAttrs.pname;
> +    version = finalAttrs.version;
> +

```suggestion
    pname = inherit (finalAttrs) pname version;
```
