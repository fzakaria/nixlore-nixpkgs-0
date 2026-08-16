From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 16 Aug 2026 19:38:28 +0000
Message-ID: <490985.rc3792653897@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.d849b27b2de7@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.d849b27b2de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3792653897
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.md b/nixos/modules/services/web-servers/traefik.md
> @@ -0,0 +1,119 @@
> [...]
> +  the usual Nix syntax.
> +
> +### routing Configuration {#module-services-traefik-usage-routing}
> +
> +The routing configuration has a similar option set to the install configuration,
> +but it also has the {option}`services.traefik.routing.dir` option, which allows
> +you to define a directory containing several Traefik routing configuration files.
> +

```suggestion
```
Covered, can be dropped
