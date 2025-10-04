From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: cleanup
Date: Sat, 04 Oct 2025 00:51:31 +0000
Message-ID: <448060.rc2403629420@nixpkgs.nixlore.dev>
In-Reply-To: <448060.patch.0afff2b7a715@nixpkgs.nixlore.dev>
References: <448060@nixpkgs.nixlore.dev> <448060.patch.0afff2b7a715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448060#discussion_r2403629420
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -190,13 +190,13 @@ in
>            }
>        '';
>  
> -      "ldap.conf".source = ldapConf;
> -    };
> +      "openldap/ldap.conf".source = ldapConf;

You're moving this file, is it a new expected location?
