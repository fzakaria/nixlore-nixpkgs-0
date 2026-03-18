From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 09:29:01 +0000
Message-ID: <500782.rc2952067431@nixpkgs.nixlore.dev>
In-Reply-To: <500782.rc2950240857@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev> <500782.rc2950240857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#discussion_r2952067431
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
> @@ -44,7 +52,7 @@ in
>        };
>        serviceConfig = {
>          Type = "exec";
> -        StateDirectory = "jellyseerr";
> +        StateDirectory = if useNewConfigLocation then "seerr" else "jellyseerr";

> This is a bit odd. If the user manually updates configDir it won't be set. But maybe that is ok?

I ... agree, but this matches existing behavior for this module
