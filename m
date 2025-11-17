From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: reinit at 5.2.0
Date: Mon, 17 Nov 2025 16:49:27 +0000
Message-ID: <462560.rc2534822962@nixpkgs.nixlore.dev>
In-Reply-To: <462560.rc2534684073@nixpkgs.nixlore.dev>
References: <462560@nixpkgs.nixlore.dev> <462560.rc2534684073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462560#discussion_r2534822962
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
> @@ -0,0 +1,265 @@
> [...]
> +    inherit (finalAttrs) pname;
> +    pkg = finalAttrs.finalPackage;
> +    data = ./deps.json;
> +    silent = false;
> +    useBwrap = false;
> +  };
> +
> +  env.JAVA_HOME = jetbrains.jdk;

https://github.com/open-ani/animeko/blob/main/docs/contributing/setup.md#%E5%87%86%E5%A4%87-jdk-jetbrains-runtime-with-jcef
