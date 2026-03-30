From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Mon, 30 Mar 2026 16:31:40 +0000
Message-ID: <500271.rc3010901009@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc3000122966@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc3000122966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3010901009
X-GitHub-Login: dblsaiko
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

If the ‘with’ has to be. Very much not a fan
