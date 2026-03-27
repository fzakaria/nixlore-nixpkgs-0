From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Fri, 27 Mar 2026 10:29:37 +0000
Message-ID: <500271.rc3000197576@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc3000088268@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc3000088268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3000197576
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +83,656 @@ let
> [...]
> +              };
> +
> +              "passdb pam" = mkOption {
> +                default = null;
> +                description = ''
> +                  Configuration for the PAM password database.
> +
> +                  See <https://doc.dovecot.org/latest/core/config/auth/databases/pam.html>.

Yeah I still want to go through all these and replace them with latest.
