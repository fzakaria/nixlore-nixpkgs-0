From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sun, 30 Nov 2025 11:02:22 +0000
Message-ID: <458884.rc2573585572@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2565800298@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2565800298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2573585572
X-GitHub-Login: Naxdy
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

I clarified the wording in the docs; an example already exists for the option itself in the module. Let me know if you think this is sufficient.
