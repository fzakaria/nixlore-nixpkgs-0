From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 18 Dec 2025 09:45:03 +0000
Message-ID: <469437.rc2630316790@nixpkgs.nixlore.dev>
In-Reply-To: <469437.patch.65b04e5fb845@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.patch.65b04e5fb845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2630316790
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daed/package.nix b/pkgs/by-name/da/daed/package.nix
> @@ -25,15 +27,20 @@ let
> [...]
>        fetcherVersion = 1;
>        hash = "sha256-+yLpSbDzr1OV/bmUUg6drOvK1ok3cBd+RRV7Qrrlp+Q=";
>      };
>  
>      nativeBuildInputs = [
>        nodejs
> -      pnpm_9.configHook
> +      pnpmConfigHook

Missing `pnpm_9`
