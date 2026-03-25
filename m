From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 25 Mar 2026 12:58:50 +0000
Message-ID: <500271.rc2988053426@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc2987854569@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc2987854569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2988053426
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +83,428 @@ let
> [...]
> +
> +                  See <https://doc.dovecot.org/2.4.2/core/summaries/settings.html#pop3_uidl_format>.
> +                '';
> +                type = nullOr str;
> +              };
> +
> +              auth_mechanisms = mkOption {
> +                default = ["plain login"];

Oh oops, that’s a mistake. That’s what I wanted to write.
