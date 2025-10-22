From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Wed, 22 Oct 2025 05:36:22 +0000
Message-ID: <437073.rc2450486513@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2449877116@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2449877116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2450486513
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,165 +4,493 @@
> [...]
> +        default = null;
> +        example = literalExpression "/path/to/static_config.toml";
> +        type = nullOr path;
> +        description = ''
> +          Path to traefik's static configuration to use.
> +
> +          ::: {.note}
> +          Using this option has precedence over {option}`services.traefik.static.settings`

Added to TODO
