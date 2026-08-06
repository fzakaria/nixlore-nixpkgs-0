From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Thu, 06 Aug 2026 14:28:53 +0000
Message-ID: <548099.rc3729659662@nixpkgs.nixlore.dev>
In-Reply-To: <548099.rc3729630268@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.rc3729630268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3729659662
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +  xdg-utils,
> +  libayatana-appindicator,
> +  wrapGAppsHook3,
> +  stdenv,
> +}:
> +
> +let
> +  isCef = !stdenv.hostPlatform.isDarwin;

Also, this (`isCef`) might be good to put in the derivation args, so it can be overridden (if that makes sense to do).
