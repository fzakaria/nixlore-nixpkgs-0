From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Sun, 05 Apr 2026 21:08:12 +0000
Message-ID: <500271.rc3037357898@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc3036716819@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc3036716819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3037357898
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +85,656 @@ let
> [...]
> +      "dovecot2"
> +      "sslCACert"
> +    ] "Use `settings.ssl_ca` for Dovecot 2.3, `settings.ssl_server_ca_file` for 2.4.")
> +    (mkRemovedOptionModule [
> +      "services"
> +      "dovecot2"
> +      "mailLocation"
> +    ] "Use `settings.mail_location` for Dovecot 2.3, `settings.mail_home` for 2.4.")

No, you're right. mail_home is what the "~" refers to, mail_path is the closer equivalent. See previous discussion https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2177828294.
