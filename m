From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Fri, 10 Apr 2026 14:45:48 +0000
Message-ID: <500271.rc3064988115@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3064988115
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +85,609 @@ let
> [...]
> +                defaultText = literalExpression "config.services.dovecot2.group";
> +                description = ''
> +                  Define the default internal group.
> +
> +                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#default_internal_group>.
> +                '';
> +                type = str;
> +              };

Any reason we keep `cfg.user` and `cfg.group` options around and don't reference these options instead?
