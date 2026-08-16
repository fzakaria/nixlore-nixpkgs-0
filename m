From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 16 Aug 2026 03:59:39 +0000
Message-ID: <524420.rc3790899965@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3790899965
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.md b/nixos/modules/services/misc/pelican-panel.md
> @@ -0,0 +1,82 @@
> [...]
> +```sh
> +pelican-artisan p:user:make --admin
> +```
> +
> +All changes to `.env` will be stored in `/var/lib/pelican`, but it is recommended to configure everything through Nix where possible;
> +make changes to `services.pelican-panel.environment` or the `secretEnvironmentFile` is recommended.
> +
> +Also, passing in a `secretEnvironmentFile` is required and the file has to exist on disk. Please use a proper secret management scheme to provide it.

```suggestion
The `secretEnvironmentFile` option has to be set to the absolute path of a file that exists. Please use a proper secret management scheme to provide it.
```
nit:
