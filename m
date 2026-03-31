From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 31 Mar 2026 00:17:34 +0000
Message-ID: <500271.rc3012807781@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc3000122966@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc3000122966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3012807781
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -822,8 +1253,10 @@ in
> [...]
> -
>    };
>  
> -  meta.maintainers = [ lib.maintainers.dblsaiko ];
> +  meta.maintainers = [
> +    lib.maintainers.dblsaiko
> +    lib.maintainers.jappie3
> +  ];

Not really a blocker.
