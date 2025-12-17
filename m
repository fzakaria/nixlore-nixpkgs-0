From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghw: init at 0.21.2
Date: Wed, 17 Dec 2025 19:59:45 +0000
Message-ID: <471745.rc2628455791@nixpkgs.nixlore.dev>
In-Reply-To: <471745.patch.6008bb8c004d@nixpkgs.nixlore.dev>
References: <471745@nixpkgs.nixlore.dev> <471745.patch.6008bb8c004d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471745#discussion_r2628455791
X-GitHub-Login: koibtw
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

```suggestion

  passthru.updateScript = nix-update-script { };

```
