From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musicfree-desktop: init at 0.0.8
Date: Wed, 18 Mar 2026 14:18:24 +0000
Message-ID: <427080.rc2953771230@nixpkgs.nixlore.dev>
In-Reply-To: <427080.patch.ed573515f5d7@nixpkgs.nixlore.dev>
References: <427080@nixpkgs.nixlore.dev> <427080.patch.ed573515f5d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427080#discussion_r2953771230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musicfree-desktop/package.nix b/pkgs/by-name/mu/musicfree-desktop/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    ./no-startup-dev-tools.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    makeWrapper
> +    (python3.withPackages (ps: [ ps.setuptools ])) # Used by node-gyp
> +    git # Used by electron-forge

```suggestion
    gitMinimal # Used by electron-forge
```
