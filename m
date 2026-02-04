From: "ethnt" <ethnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Wed, 04 Feb 2026 21:32:04 +0000
Message-ID: <486972.rc2766063404@nixpkgs.nixlore.dev>
In-Reply-To: <486972.rc2765171219@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev> <486972.rc2765171219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#discussion_r2766063404
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracearr/package.nix b/pkgs/by-name/tr/tracearr/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-KE/kMB620+Eksq21uaqzEeoQVIlJN2cEEkJVh9/ccBE=";
> +  };
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    pnpm = pnpm_9;
> +    fetcherVersion = 1;

Misread the documentation as the version of the _dependencies_, rather than the fetcher.
