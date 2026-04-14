From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Tue, 14 Apr 2026 03:39:36 +0000
Message-ID: <502388.rc3077005423@nixpkgs.nixlore.dev>
In-Reply-To: <502388.rc3075570836@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.rc3075570836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3077005423
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,346 @@
> [...]
> +    "err" = 3;
> +    "warning" = 4;
> +    "notice" = 5;
> +    "info" = 6;
> +    "debug" = 7;
> +  };
> +  logLevel = lib.getAttr cfg.logLevel logLevelMappings;
> +in

Added the `iptables` binding and wired it into the service path.
