From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add support connections via Multipath TCP
Date: Thu, 26 Feb 2026 08:03:52 +0000
Message-ID: <430438.rc2857526159@nixpkgs.nixlore.dev>
In-Reply-To: <430438.rc2737494639@nixpkgs.nixlore.dev>
References: <430438@nixpkgs.nixlore.dev> <430438.rc2737494639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430438#discussion_r2857526159
X-GitHub-Login: Izorkin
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

Removed this patch.
