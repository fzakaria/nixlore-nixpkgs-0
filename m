From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Sun, 05 Apr 2026 20:56:37 +0000
Message-ID: <500271.rc3037346342@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc3036734725@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc3036734725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3037346342
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +85,656 @@ let
> [...]
> +                  };
> +                });
> +              };
> +
> +              # 2.3-only options
> +
> +              mail_location = mkOption {
> +                default = if isPre24 then "maildir:/var/spool/mail/%u" else null;

It did not. You must have been looking at the example: https://github.com/nixos/nixpkgs/blob/master/nixos/modules/services/mail/dovecot.nix#L382C1-L382C74
