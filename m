From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabularis: init at 0.9.12
Date: Sat, 28 Mar 2026 11:00:25 +0000
Message-ID: <503623.rc3004702344@nixpkgs.nixlore.dev>
In-Reply-To: <503623.patch.d33f8692f848@nixpkgs.nixlore.dev>
References: <503623@nixpkgs.nixlore.dev> <503623.patch.d33f8692f848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503623#discussion_r3004702344
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    repo = "tabularis";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-BmzApwXzPZVEFXg2uVF6JWHiw3Pd8XmODul6WkXTouE=";
> +  };
> +
> +  patches = [
> +    ./disable-updater.patch
> +  ];

```suggestion
  ];
  
  strictDeps = true;
  
  cargoRoot = "src-tauri";
  buildAndTestSubdir = finalAttrs.cargoRoot;
  
  cargoHash = "sha256-YLt43JDwf1koXKTDOe4ntqMrkSIJza4wukZERQdS3aE=";
```
