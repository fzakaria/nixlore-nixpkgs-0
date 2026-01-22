From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: allow deploying closures
Date: Thu, 22 Jan 2026 10:12:05 +0000
Message-ID: <482430.rc2716214893@nixpkgs.nixlore.dev>
In-Reply-To: <482430.rc2714568524@nixpkgs.nixlore.dev>
References: <482430@nixpkgs.nixlore.dev> <482430.rc2714568524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482430#discussion_r2716214893
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
> @@ -297,6 +297,15 @@ def build_and_activate_system(
>              target_host=target_host,
>              profile=profile,
>          )
> +    elif args.store_path:

ok, fixed
