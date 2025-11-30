From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sun, 30 Nov 2025 20:35:14 +0000
Message-ID: <458884.rc2574788202@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2574779639@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2574779639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2574788202
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.md b/nixos/modules/services/networking/nextcloud-spreed-signaling.md
> @@ -0,0 +1,64 @@
> [...]
> +    forceSSL = true;
> +  };
> +}
> +```
> +
> +## NATS {#module-services-nextcloud-spreed-signaling-nats}
> +
> +By default, `services.nextcloud-spreed-signaling` uses an internal / loopback NATS implementation.

As per their config docs:

https://github.com/strukturag/nextcloud-spreed-signaling/blob/master/server.conf.in#L157-L161

As a side note, I'm also running it this way, without an external NATS.
