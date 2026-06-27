From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Sat, 27 Jun 2026 13:24:09 +0000
Message-ID: <531455.rc3486082870@nixpkgs.nixlore.dev>
In-Reply-To: <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev> <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#discussion_r3486082870
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -6,118 +6,431 @@
> [...]
> +      LDAP support is automatically enabled when `services.netbox.ldapConfigFile` is configured.
> +    '')
> +    (mkRenamedOptionModule
> +      [ "services" "netbox" "ldapConfigPath" ]
> +      [ "services" "netbox" "ldapConfigFile" ]
> +    )
> +    (mkRemovedOptionModule [ "services" "nginx" "gunicornArgs" ] ''
> +      Removed in favor of `services.netbox.gunicorn.extraArgs`, an attribue set passed to `lib.cli.toCommandLineGNU`.

Nit: 'attribu(t)e'
