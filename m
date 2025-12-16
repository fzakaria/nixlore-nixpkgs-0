From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: 3.2.10 -> 3.2.11
Date: Tue, 16 Dec 2025 21:24:10 +0000
Message-ID: <468782.rc2624786975@nixpkgs.nixlore.dev>
In-Reply-To: <468782.patch.6661f558440b@nixpkgs.nixlore.dev>
References: <468782@nixpkgs.nixlore.dev> <468782.patch.6661f558440b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468782#discussion_r2624786975
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
> @@ -1,73 +1,65 @@
> [...]
> +    ELECTRON_SKIP_BINARY_DOWNLOAD = true;
> +  };
>  
>    buildPhase = ''
>      runHook preBuild
>  
> -    yarn --offline quasar build --mode electron --skip-pkg
> +    patchShebangs node_modules/

`yarn-berry.yarnBerryConfigHook` does this so it's no longer necessary here
```suggestion
```
