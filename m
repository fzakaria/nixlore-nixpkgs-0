From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-docs: 5.7.0 -> 6.0.4
Date: Wed, 28 Oct 2026 20:37:20 +0000
Message-ID: <572618.rc4405816904@nixpkgs.nixlore.dev>
In-Reply-To: <572618.patch.5cebb1d3ef34@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev> <572618.patch.5cebb1d3ef34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618#discussion_r4405816904
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -156,9 +184,117 @@ in
> [...]
> +          options = {
> +            POSTGRES = mkOption {
> +              type = types.str;
> +              description = ''
> +                Connection URL to PostgreSQL.
> +                See the [upstream docs on the format](https://github.com/suitenumerique/docs/tree/v6.0.0/src/yhub-server#database-schema-yarn-init-db) for more information.
> +                It's possible to override parameters of this URL via
> +                [the supported environment variables](https://github.com/porsager/postgres/tree/v3.4.9#usage) of the client library.

Wouldn't
```suggestion
                [the supported environment variables](https://github.com/porsager/postgres/tree/v3.4.9#environmental-variables) of the client library.
```

make more sense here?

I'm not happy that it seemingly doesn't support `PGPASSWORD_FILE` or similar
