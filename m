From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 08 Oct 2026 01:48:44 +0000
Message-ID: <524420.rc4213801579@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4213801579
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.md b/nixos/modules/services/misc/pelican-wings.md
> @@ -0,0 +1,99 @@
> [...]
> +}
> +```
> +
> +The `secretConfigurationFile` option has to be set to the absolute path of a file that exists. Please use a [proper secret management scheme](https://wiki.nixos.org/wiki/Comparison_of_secret_managing_schemes) to provide it.
> +
> +## Using traefik as a reverse proxy {#module-pelican-wings-traefik}
> +
> +The module has support for using traefik as a reverse proxy. See the docs for [](#module-traefik) on how to enable it.

```suggestion
The module has support for using traefik as a reverse proxy. See the docs for {option}`services.traefik` on how to enable it.
```
