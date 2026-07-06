From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Mon, 06 Jul 2026 00:06:00 +0000
Message-ID: <531455.rc3525878650@nixpkgs.nixlore.dev>
In-Reply-To: <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev> <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#discussion_r3525878650
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -6,118 +6,431 @@
> [...]
> +    postgresql.createLocally = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = ''
> +        Whether to enable and set up PostgreSQL locally.
> +
> +        This will automatically created a database and a local user, that can
> +        authenticate over  Unix domain sockets with `SO_PEERCRED`.

```suggestion
        authenticate over Unix domain sockets with `SO_PEERCRED`.
```
