From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Wed, 29 Jul 2026 13:36:11 +0000
Message-ID: <490230.rc3674758165@nixpkgs.nixlore.dev>
In-Reply-To: <490230.rc3674746542@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev> <490230.rc3674746542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#discussion_r3674758165
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playwright-cli/package.nix b/pkgs/by-name/pl/playwright-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  npmDepsHash = "sha256-4x3ozVrST6LtLoHl9KtmaOKrkYwCK84fwEREaoNaESc=";
> +
> +  dontNpmBuild = true;
> +
> +  # playwright-cli imports playwright/lib/cli/client/program, which current
> +  # nixpkgs playwright-test does not export, so keep the vendored Playwright
> +  # until nixpkgs Playwright is updated to a compatible version.

Take a look at the `playwright-mcp` recipe as a reference.
