From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add support connections via Multipath TCP
Date: Wed, 28 Jan 2026 16:33:57 +0000
Message-ID: <430438.rc2737494639@nixpkgs.nixlore.dev>
In-Reply-To: <430438.patch.02942b58964f@nixpkgs.nixlore.dev>
References: <430438@nixpkgs.nixlore.dev> <430438.patch.02942b58964f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430438#discussion_r2737494639
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -274,11 +274,22 @@ with lib;
> [...]
> +    };
> +
>      reuseport = mkOption {
>        type = types.bool;
>        default = false;
>        description = ''
> -        Create an individual listening socket .
> +        Create an individual listening socket.

I'd put this in a separate commit, to make clean `git blame` experiences cleaner.
