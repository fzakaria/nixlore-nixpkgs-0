From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Tue, 11 Aug 2026 11:05:37 +0000
Message-ID: <545183.rc3757376612@nixpkgs.nixlore.dev>
In-Reply-To: <545183.r4905529319@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.r4905529319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3757376612
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pumpkin-mc.nix b/nixos/modules/services/games/pumpkin-mc.nix
> @@ -0,0 +1,1046 @@
> [...]
> +        StartLimitIntervalSec = 120;
> +        StartLimitBurst = 5;
> +        TimeoutStopSec = 120;
> +        LimitNOFILE = 65536;
> +
> +        DynamicUser = true;
> +        StateDirectory = "pumpkin-mc";
> +        WorkingDirectory = "/var/lib/pumpkin-mc";

configurable baseDir would be good, search for `baseDir` for references
