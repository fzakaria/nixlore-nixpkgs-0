From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serve: init at 14.2.4, dokieli: nodePackages.serve -> serve
Date: Thu, 28 Aug 2025 02:37:24 +0000
Message-ID: <437493.rc2305989614@nixpkgs.nixlore.dev>
In-Reply-To: <437493.patch.0834814d77c6@nixpkgs.nixlore.dev>
References: <437493@nixpkgs.nixlore.dev> <437493.patch.0834814d77c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437493#discussion_r2305989614
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serve/package.nix b/pkgs/by-name/se/serve/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 2;
> +    hash = "sha256-IJMu0XHwEn2TZP/He79FFGl/PeXOCTD51lIgmImpyKo=";
> +  };
> +
> +  npmConfigHook = pnpm_9.configHook;
> +
> +  npmBuildScript = "compile";

This isn't useful unless you use the content of dist/.
