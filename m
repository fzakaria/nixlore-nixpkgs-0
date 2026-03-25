From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 25 Mar 2026 12:27:26 +0000
Message-ID: <500271.rc2987869193@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2987869193
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +83,428 @@ let
> [...]
> +                description = ''
> +                  This setting indicates the location for users’ mailboxes.
> +
> +                  This option is exclusive to Dovecot 2.3.
> +
> +                  See <https://doc.dovecot.org/2.3/settings/core/#core_setting-mail_location>.
> +                '';
> +              };

Missing a type. Dropping this eventually would be fine with me, since we can set this per userdb, too.
