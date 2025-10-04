From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: cleanup
Date: Sat, 04 Oct 2025 01:57:30 +0000
Message-ID: <448060.rc2403661568@nixpkgs.nixlore.dev>
In-Reply-To: <448060.rc2403629420@nixpkgs.nixlore.dev>
References: <448060@nixpkgs.nixlore.dev> <448060.rc2403629420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448060#discussion_r2403661568
X-GitHub-Login: MarcelCoding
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

Ohh that's from stable. In unstable, this moved to ldap.conf.
