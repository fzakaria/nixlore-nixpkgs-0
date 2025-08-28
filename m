From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serve: init at 14.2.4, dokieli: nodePackages.serve -> serve
Date: Thu, 28 Aug 2025 01:46:51 +0000
Message-ID: <437493.rc2305895430@nixpkgs.nixlore.dev>
In-Reply-To: <437493.rc2304803776@nixpkgs.nixlore.dev>
References: <437493@nixpkgs.nixlore.dev> <437493.rc2304803776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437493#discussion_r2305895430
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serve/package.nix b/pkgs/by-name/se/serve/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    fetcherVersion = 2;
> +    hash = "sha256-cRTKqfzoL2wzfZg6GgUBVA9THNGTFouWa3T1OzQiiGA=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    pnpm install

Anyway, `pnpm install` shouldn't be part of the `installPhase`.
