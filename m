From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 11:31:42 +0000
Message-ID: <437073.rc2447804423@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2446982755@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2446982755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2447804423
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,165 +4,493 @@
> [...]
> +    plugins = mkOption {
> +      default = [ ];
> +      type = listOf package;
> +      example = literalExpression "[ pkgs.fosrl-badger ]";
>        description = ''
> -        Dynamic configuration for Traefik.
> +        List of plugins to be added to the `services.traefik.static.settings.localPlugins` attribute in the static configuration. These plugins are usually packaged in Nixpkgs, and are managed by Nix.
>        '';

Will do.
