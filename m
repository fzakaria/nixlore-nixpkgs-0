From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use services.locate.output as plocate's default database
Date: Wed, 04 Nov 2026 14:34:33 +0000
Message-ID: <582728.rc4468856387@nixpkgs.nixlore.dev>
In-Reply-To: <582728.patch.6354d4ad9572@nixpkgs.nixlore.dev>
References: <582728@nixpkgs.nixlore.dev> <582728.patch.6354d4ad9572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582728#discussion_r4468856387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -64,6 +72,10 @@ in
>        default = "/var/cache/locatedb";
>        description = ''
>          The database file to build.
> +
> +        When using plocate, this is also compiled in as the default database
> +        of {command}`updatedb` and {command}`locate`, so changing it from the
> +        default makes the package build locally instead of using the binary cache.

```suggestion
        When using plocate, this is also compiled in as the default database
        of {command}`updatedb` and {command}`locate`.
```
