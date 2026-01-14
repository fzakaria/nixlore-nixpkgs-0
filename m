From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tailscale-services: init Tailscale Service configuration module
Date: Wed, 14 Jan 2026 07:09:09 +0000
Message-ID: <465512.rc2689218018@nixpkgs.nixlore.dev>
In-Reply-To: <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
References: <465512@nixpkgs.nixlore.dev> <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465512#discussion_r2689218018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-services.nix b/nixos/modules/services/networking/tailscale-services.nix
> @@ -0,0 +1,292 @@
> [...]
> +                  - tcp: Layer 4 TCP endpoint
> +                  - tls-terminated-tcp: Layer 4 TLS-terminated TCP endpoint
> +
> +                  Examples:
> +                  - "https:443" = "http://localhost:8080"
> +                  - "http:80" = "http://localhost:3000"
> +                  - "tcp:5432" = "tcp://localhost:5432"
> +                  - "https:443:/api" = "http://localhost:8081"

Would be nice if the examples corrospond to the protocols above.
