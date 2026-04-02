From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Thu, 02 Apr 2026 01:21:59 +0000
Message-ID: <502388.rc3025410524@nixpkgs.nixlore.dev>
In-Reply-To: <502388.patch.a580213d749c@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.patch.a580213d749c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3025410524
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,308 @@
> [...]
> +    "notice" = 5;
> +    "info" = 6;
> +    "debug" = 7;
> +  };
> +  logLevel = lib.getAttr cfg.logLevel logLevelMappings;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ mrene ];

Can you put yourself here instead? mrene hasn't touched the previous PR in quite a while.

I'm currently the maintainer for `services.matter-server`, feel free to add me here as well.
