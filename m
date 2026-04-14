From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Tue, 14 Apr 2026 03:40:00 +0000
Message-ID: <502388.rc3077006384@nixpkgs.nixlore.dev>
In-Reply-To: <502388.rc3075582923@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.rc3075582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3077006384
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,346 @@
> [...]
> +      {
> +        assertion = cfg.radio.device != null || cfg.radio.url != null;
> +        message = "services.openthread-border-router requires either radio.device or radio.url to be set.";
> +      }
> +      {
> +        assertion = !config.networking.nftables.enable;
> +        message = "services.openthread-border-router requires iptables and is not compatible with nftables.";
> +      }

Removed.
