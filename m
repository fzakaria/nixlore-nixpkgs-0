From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 01 Nov 2026 14:26:28 +0000
Message-ID: <524420.rc4436037307@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4436037307
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.md b/nixos/modules/services/misc/pelican-panel.md
> @@ -0,0 +1,104 @@
> [...]
> +
> +```sh
> +pelican-artisan p:user:make --admin
> +```
> +
> +The `secretEnvironmentFile` option has to be set to the absolute path of a file that exists. Please use a [proper secret management scheme](https://wiki.nixos.org/wiki/Comparison_of_secret_managing_schemes) to provide it.
> +
> +By default, the panel runs using Caddy on an insecure port ([](#opt-services.pelican-panel.port)). Caddy will not listen on ports 80 and 443.

```suggestion
By default, the panel runs using Caddy on an insecure port ([](#opt-services.pelican-panel.caddyPort)). Caddy will not listen on ports 80 and 443.
```
