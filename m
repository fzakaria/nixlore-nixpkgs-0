From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nh: meta rewrite
Date: Sun, 30 Nov 2025 05:17:43 +0000
Message-ID: <466437.rc2573351731@nixpkgs.nixlore.dev>
In-Reply-To: <466437.patch.24696305aa50@nixpkgs.nixlore.dev>
References: <466437@nixpkgs.nixlore.dev> <466437.patch.24696305aa50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466437#discussion_r2573351731
X-GitHub-Login: drupol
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

Why this?
