From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Tue, 12 May 2026 16:14:18 +0000
Message-ID: <490985.rc3228025902@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3228025902
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,551 @@
> [...]
> +        "services"
> +        "traefik"
> +        "staticConfigFile"
> +      ]
> +      [
> +        "services"
> +        "traefik"
> +        "static"

The traefik docs call it install (instead of static) and routing (instead of dynamic) config now. Maybe we should adopt the new terminology if we make significant changes to how the module is configured anyway.

https://doc.traefik.io/traefik/getting-started/configuration-overview/
