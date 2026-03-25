From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 25 Mar 2026 10:24:17 +0000
Message-ID: <500271.rc2987229350@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc2974954450@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc2974954450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2987229350
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -439,7 +488,7 @@ in
>  
>      imapsieve.mailbox = mkOption {
>        default = [ ];
> -      description = "Configure Sieve filtering rules on IMAP actions";
> +      description = "Configure Sieve filtering rules on IMAP actions, this option is no longer used starting from Dovecot version 2.4.";

It's already an assertion message, can I just drop this? Or what do you mean by "proper note"?
