From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Thu, 19 Feb 2026 01:35:41 +0000
Message-ID: <471684.rc2825231566@nixpkgs.nixlore.dev>
In-Reply-To: <471684.patch.b99f23b3f606@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev> <471684.patch.b99f23b3f606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2825231566
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/websurfx.nix b/nixos/modules/services/web-apps/websurfx.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +      # Website
> +      colorscheme = lib.mkDefault "catppuccin-mocha";
> +      theme = lib.mkDefault "simple";
> +      animation = lib.mkDefault "simple-frosted-glow";
> +
> +      # Caching
> +      redis_url = lib.mkDefault "redis://127.0.0.1:8082";

Nitpick: delete or comment this out to avoid confusions.
