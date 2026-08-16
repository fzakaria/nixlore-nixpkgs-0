From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 16 Aug 2026 19:40:09 +0000
Message-ID: <490985.rc3792657001@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.d849b27b2de7@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.d849b27b2de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3792657001
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.md b/nixos/modules/services/web-servers/traefik.md
> @@ -0,0 +1,119 @@
> [...]
> +[upstream-1]: https://traefik.io
> +[upstream-2]: https://doc.traefik.io/traefik/getting-started/configuration-overview
> +[upstream-3]: https://plugins.traefik.io/plugins
> +[upstream-4]: https://doc.traefik.io/traefik/https/acme/#providers
> +
> +## Migrating to 26.11 {#module-services-traefik-migrating-to-26.11}
> +
> +The Traefik module now features new ways to deploy the routing and install configuration files. Move your existing declarative install and routing configurations to `services.traefik.install.settings` and `services.traefik.routing.files."my-application".settings` respectively. The `services.traefik.routing.settings` option is available for a simpler migration without needing to define a filename like `my-application`, but this option will be removed in NixOS 27.05. The option to use `EnvSubst` to substitute environment variables has been removed, as using environment variables to store secrets is already supported by the {option}`services.traefik.environmentFiles`.

```suggestion
```

Covered, can be dropped
