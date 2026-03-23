From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Mon, 23 Mar 2026 12:50:47 +0000
Message-ID: <500271.rc2974839121@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2974839121
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +81,269 @@ let
> [...]
> +        attrsOf valueType;
> +      description = ''
> +        Dovecot configuration, see <https://doc.dovecot.org/2.4.0/core/summaries/settings.html#all-dovecot-settings>
> +        for all available options.
> +
> +        ::: {.warning}
> +        Note that you risk overriding values set by the other {option}`services.dovecot2.*` options if you use them
> +        in combination with [{option}`services.dovecot2.settings`](#opt-services.dovecot2.settings).

WDYT:

> Explicit settings in {option}`services.dovecot2.settings` can silently override values set by other `services.dovecot2.*` options.
