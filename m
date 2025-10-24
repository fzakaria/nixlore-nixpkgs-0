From: "IdaCryze" <IdaCryze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logisim-evolution: 3.9.0 -> 4.0.0
Date: Fri, 24 Oct 2025 23:12:53 +0000
Message-ID: <454934.rc2462192778@nixpkgs.nixlore.dev>
In-Reply-To: <454934.rc2455920757@nixpkgs.nixlore.dev>
References: <454934@nixpkgs.nixlore.dev> <454934.rc2455920757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454934#discussion_r2462192778
X-GitHub-Login: IdaCryze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logisim-evolution/package.nix b/pkgs/by-name/lo/logisim-evolution/package.nix
> @@ -18,11 +18,11 @@ let
> [...]
> -  version = "3.9.0";
> +  version = "4.0.0";
>  
>    src = fetchurl {
>      url = "https://github.com/logisim-evolution/logisim-evolution/releases/download/v${finalAttrs.version}/logisim-evolution-${finalAttrs.version}-all.jar";
> -    hash = "sha256-QxU1h6LKzWy25wtXgEufPT0KsIsLhrKnq9CRcS4Mlzc=";
> +    hash = "sha256-aZ+VekHVLAtPy8KJmhWpGC6RwZBui31lNCCABDhxYfQ=";
>    };

Because the package is currently not built from source by nix.
