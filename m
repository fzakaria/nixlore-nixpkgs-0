From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Tue, 10 Feb 2026 16:52:25 +0000
Message-ID: <486412.rc2789136009@nixpkgs.nixlore.dev>
In-Reply-To: <486412.rc2784658414@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.rc2784658414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2789136009
X-GitHub-Login: Superredstone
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

Same issue
