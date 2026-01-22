From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: allow deploying closures
Date: Thu, 22 Jan 2026 10:14:09 +0000
Message-ID: <482430.rc2716222065@nixpkgs.nixlore.dev>
In-Reply-To: <482430.rc2714564604@nixpkgs.nixlore.dev>
References: <482430@nixpkgs.nixlore.dev> <482430.rc2714564604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482430#discussion_r2716222065
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
> @@ -179,9 +179,23 @@ It must be one of the following:
>  *--rollback*
>  	Instead of building a new configuration as specified by
>  	_/etc/nixos/configuration.nix_, roll back to the previous configuration.
> -	(The previous configuration is defined as the one before the “current”
> +	(The previous configuration is defined as the one before the "current"

force of habit, reverted :)
