From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Mon, 24 Aug 2026 11:49:39 +0000
Message-ID: <554366.rc3843168983@nixpkgs.nixlore.dev>
In-Reply-To: <554366.rc3842780480@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.rc3842780480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3843168983
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -0,0 +1,125 @@
> [...]
> +      pages = lib.mkOptionDefault "tcp/0.0.0.0:${toString cfg.port}";
> +      caddy = lib.mkOptionDefault (
> +        if cfg.caddyPort == null then "-" else "tcp/0.0.0.0:${toString cfg.caddyPort}"
> +      );
> +      metrics = lib.mkOptionDefault (
> +        if cfg.metricsPort == null then "-" else "tcp/0.0.0.0:${toString cfg.metricsPort}"
> +      );
> +    };

Thanks for pointing to this, I dropped these options.
