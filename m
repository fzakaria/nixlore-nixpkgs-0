From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Wed, 26 Nov 2025 17:04:07 +0000
Message-ID: <458884.rc2565800298@nixpkgs.nixlore.dev>
In-Reply-To: <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2565800298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.md b/nixos/modules/services/networking/nextcloud-spreed-signaling.md
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +}
> +```
> +
> +## NATS {#module-services-nextcloud-spreed-signaling-nats}
> +
> +By default, `services.nextcloud-spreed-signaling` uses an internal / loopback NATS implementation.
> +To connect to an actual NATS backend (e.g. one enabled via `services.nats`), set [`services.nextcloud-spreed-signaling.settings.nats.url`](#opt-services.nextcloud-spreed-signaling.settings.nats.url) accordingly.

What would be accordingly? Maybe we should give an example?
