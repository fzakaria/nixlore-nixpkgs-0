From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Thu, 01 Jan 2026 19:11:10 +0000
Message-ID: <464322.rc2656557781@nixpkgs.nixlore.dev>
In-Reply-To: <464322.rc2655798563@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev> <464322.rc2655798563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#discussion_r2656557781
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -963,6 +970,7 @@ let
>                        || cfg.pamMount
>                        || cfg.kwallet.enable
>                        || cfg.enableGnomeKeyring
> +                      || cfg.enableUMask

Good catch! That was due to a wrong copy-paste (I based my `pamOpts` option on `enableGnomeKeyring`'s code).

Fixed it.
