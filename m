From: "RobertCraigie" <RobertCraigie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Wed, 01 Oct 2025 09:35:49 +0000
Message-ID: <447604.rc2393992542@nixpkgs.nixlore.dev>
In-Reply-To: <447604.rc2393776592@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev> <447604.rc2393776592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#discussion_r2393992542
X-GitHub-Login: RobertCraigie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glide-browser/package.nix b/pkgs/by-name/gl/glide-browser/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +    pnpmDeps = pnpm.fetchDeps {
> +      inherit (finalAttrs) pname version src;
> +      fetcherVersion = 2;
> +      hash = "sha256-qi/pXZVMnRSLauMGqPisfB4uRl4zBoL4A8rqNPrfYsE=";
> +    };
> +
> +    buildPhase = ''

Thanks, tbc you're talking about adding `runHook preBuild` and co? If so, I added them.
