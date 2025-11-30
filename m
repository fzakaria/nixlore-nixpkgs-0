From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nh: meta rewrite
Date: Sun, 30 Nov 2025 15:33:52 +0000
Message-ID: <466437.rc2573952967@nixpkgs.nixlore.dev>
In-Reply-To: <466437.rc2573351731@nixpkgs.nixlore.dev>
References: <466437@nixpkgs.nixlore.dev> <466437.rc2573351731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466437#discussion_r2573952967
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -27,4 +27,20 @@ symlinkJoin {
> [...]
> +      homepage
> +      license
> +      mainProgram
> +      maintainers
> +      ;
> +
> +    # To prevent builds on hydra
> +    hydraPlatforms = [ ];

If you're curious, https://github.com/NixOS/nixpkgs/blob/9a7b80b6f82a71ea04270d7ba11b48855681c4b0/pkgs/applications/editors/neovim/wrapper.nix#L370
