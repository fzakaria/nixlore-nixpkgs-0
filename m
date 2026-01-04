From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sub-store: init; nixosTests.sub-store: init
Date: Sun, 04 Jan 2026 13:29:29 +0000
Message-ID: <476275.rc2659667134@nixpkgs.nixlore.dev>
In-Reply-To: <476275.rc2659644284@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev> <476275.rc2659644284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275#discussion_r2659667134
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sub-store.nix b/nixos/modules/services/web-apps/sub-store.nix
> @@ -0,0 +1,144 @@
> [...]
> +      ];
> +
> +      environment = {
> +        SUB_STORE_FRONTEND_HOST = cfg.host;
> +        SUB_STORE_FRONTEND_PORT = toString cfg.frontendPort;
> +        SUB_STORE_BACKEND_API_HOST = cfg.host;
> +        SUB_STORE_BACKEND_API_PORT = toString cfg.port;
> +        SUB_STORE_DATA_BASE_PATH = "%S/sub-store";

I prefer to keep things simple, since there isn't even a clear upstream doc to describe what they are.
