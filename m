From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 08 Oct 2026 01:48:17 +0000
Message-ID: <524420.rc4213799487@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4213799487
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.md b/nixos/modules/services/misc/pelican-panel.md
> @@ -0,0 +1,104 @@
> [...]
> +## Environment {#module-pelican-panel-environment}
> +
> +All changes to `.env` will be stored in `/var/lib/pelican`, but it is recommended to configure everything through Nix where possible;
> +make changes with [](#opt-services.pelican-panel.environment) or [](#opt-services.pelican-panel.secretEnvironmentFile).
> +
> +## Using traefik as a reverse proxy {#module-pelican-panel-traefik}
> +
> +The module has support for using traefik as a reverse proxy. See the docs for [](#module-traefik) on how to enable it.

```suggestion
The module has support for using traefik as a reverse proxy. See the docs for {option}`services.traefik` on how to enable it.
```
the `#module-traefik` section does not exist in the manual, which is causing the build/CI to fail
