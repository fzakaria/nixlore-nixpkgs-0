From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Sun, 28 Jun 2026 14:29:21 +0000
Message-ID: <534694.rc3488028757@nixpkgs.nixlore.dev>
In-Reply-To: <534694.patch.bdc1db11ddda@nixpkgs.nixlore.dev>
References: <534694@nixpkgs.nixlore.dev> <534694.patch.bdc1db11ddda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534694#discussion_r3488028757
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-app-library/package.nix b/pkgs/by-name/co/cosmic-app-library/package.nix
> @@ -10,13 +10,13 @@
>  }:
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
> -  pname = "cosmic-applibrary";
> +  pname = "cosmic-app-library";

Add an alias for backwards compatibility
