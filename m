From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trailbase: init at 0.32.2
Date: Mon, 17 Aug 2026 12:08:37 +0000
Message-ID: <552737.rc3796188079@nixpkgs.nixlore.dev>
In-Reply-To: <552737.patch.8c996ba5679f@nixpkgs.nixlore.dev>
References: <552737@nixpkgs.nixlore.dev> <552737.patch.8c996ba5679f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552737#discussion_r3796188079
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    pnpm
> +    pnpmConfigHook
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  buildInputs = [ geos ];
> +
> +  env.TRAILBASE_SKIP_PNPM_INSTALL = "1";

maybe move this close to `patches` and comment that this is from the patch
