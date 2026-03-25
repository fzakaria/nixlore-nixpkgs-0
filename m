From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nglview: fix build
Date: Wed, 25 Mar 2026 07:59:27 +0000
Message-ID: <502634.rc2986457054@nixpkgs.nixlore.dev>
In-Reply-To: <502634.rc2983123717@nixpkgs.nixlore.dev>
References: <502634@nixpkgs.nixlore.dev> <502634.rc2983123717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502634#discussion_r2986457054
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nglview/default.nix b/pkgs/development/python-modules/nglview/default.nix
> @@ -18,32 +17,23 @@
> [...]
> +    hash = "sha256-LAz/LFseKgpy4zkwh85ErgMIUkxapflTV4EtPtvCboM=";
>    };
> 
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRelaxDeps = [ "numpy" ];

```
┃        > Checking runtime dependencies for nglview-4.0-py3-none-any.whl
┃        >   - numpy<2.3 not satisfied by version 2.4.2
```
