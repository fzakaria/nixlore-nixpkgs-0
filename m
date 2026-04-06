From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Mon, 06 Apr 2026 14:20:46 +0000
Message-ID: <506976.rc3039893949@nixpkgs.nixlore.dev>
In-Reply-To: <506976.rc3039446496@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.rc3039446496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r3039893949
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2547,6 +2547,14 @@ with pkgs;
> [...]
>  
> +  gradient-cli = callPackage ../development/tools/continuous-integration/gradient/cli.nix { };
> +
> +  gradient-frontend =
> +    callPackage ../development/tools/continuous-integration/gradient/frontend.nix
> +      { };
> +
> +  gradient-server = callPackage ../development/tools/continuous-integration/gradient/server.nix { };

I think the issue is that they all use this `common.nix`.
