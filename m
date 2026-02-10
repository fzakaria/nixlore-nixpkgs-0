From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Tue, 10 Feb 2026 12:29:39 +0000
Message-ID: <486412.rc2787678202@nixpkgs.nixlore.dev>
In-Reply-To: <486412.rc2784658414@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.rc2784658414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2787678202
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      inherit pname version src;
> +      sourceRoot = "${src.name}/frontend";
> +      hash = "sha256-ZynX6SCeUG1g1y2iLfJnEncYCiAAqWH2H8G6WD6RSzw=";
> +      pnpm = pnpm_10;
> +      fetcherVersion = 1;
> +    };
> +    pnpmRoot = "frontend";
> +  };

> If i try to build without this hack the build fails timing out on pnpm packages installation.

You tried rebasing this on master and still get that issue?
