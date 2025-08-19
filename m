From: "xavwe" <xavwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-nerdy: init at 0.0.8
Date: Tue, 19 Aug 2025 15:43:35 +0000
Message-ID: <434862.rc2285664477@nixpkgs.nixlore.dev>
In-Reply-To: <434862.rc2285616559@nixpkgs.nixlore.dev>
References: <434862@nixpkgs.nixlore.dev> <434862.rc2285616559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434862#discussion_r2285664477
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-nerdy/package.nix b/pkgs/by-name/ro/rofi-nerdy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "Rolv-Apneseth";
> +    repo = "rofi-nerdy";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Sfo9p/4aqR6DRo7mXihQpn0MvVCFPh/izNQiVEzk/LM=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

I have opened a pull request for that. https://github.com/Rolv-Apneseth/rofi-nerdy/pull/7
