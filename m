From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 03:55:06 +0000
Message-ID: <482512.rc2715206630@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2715127253@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2715127253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2715206630
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -5,164 +5,430 @@
> [...]
> +        description = ''
> +          Path to traefik's static configuration to use.
> +          ::: {.note}
> +          Using this option has precedence over {option}`services.traefik.static.settings`
> +          :::
> +        '';
> +      };
> +      settings = mkOption {

This will be left for another PR.
