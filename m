From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghw: init at 0.21.2
Date: Fri, 19 Dec 2025 14:18:49 +0000
Message-ID: <471745.rc2635244481@nixpkgs.nixlore.dev>
In-Reply-To: <471745.rc2628455791@nixpkgs.nixlore.dev>
References: <471745@nixpkgs.nixlore.dev> <471745.rc2628455791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471745#discussion_r2635244481
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghw/package.nix b/pkgs/by-name/gh/ghw/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-WZGEhrgHmJ/4puvDPYLq3iU+Ddf1PnptRj0ehcDbjZQ=";
> +  };
> +
> +  subPackages = [ "./cmd/..." ];
> +  doCheck = false; # wants to read from /sys and other places not allowed
> +
> +  vendorHash = "sha256-lItNgi65HQASNQufUdhvEoNtrltkW+0hBHUlFZjfneE=";
> +

updated, PTAL
