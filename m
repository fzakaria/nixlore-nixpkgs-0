From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.adbutils: init at 2.12.0
Date: Sat, 30 May 2026 22:31:17 +0000
Message-ID: <525635.rc3329407425@nixpkgs.nixlore.dev>
In-Reply-To: <525635.patch.9f49d219bfcd@nixpkgs.nixlore.dev>
References: <525635@nixpkgs.nixlore.dev> <525635.patch.9f49d219bfcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525635#discussion_r3329407425
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adbutils/default.nix b/pkgs/development/python-modules/adbutils/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  env = {
> +    PBR_VERSION = finalAttrs.version;
> +  };

definitely optional
```suggestion
  env.PBR_VERSION = finalAttrs.version;
```
