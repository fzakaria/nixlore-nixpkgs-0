From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Sun, 05 Jul 2026 16:10:37 +0000
Message-ID: <501943.rc3525200700@nixpkgs.nixlore.dev>
In-Reply-To: <501943.patch.25fe70567511@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.patch.25fe70567511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3525200700
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -88,25 +133,26 @@ in
> [...]
> -        ```
> -          INSERT INTO `services` (`id`, `service`, `pattern`) VALUES ('1', 'sync-1.5', '{node}/1.5/{uid}');
> -          INSERT INTO `nodes` (`id`, `service`, `node`, `available`, `current_load`,
> -              `capacity`, `downed`, `backoff`)
> -            VALUES ('1', '1', 'https://mydomain.tld', '1', '0', '10', '0', '0');
> -        ```
> +        one service and one nodes by inserting them into the database manually, e.g.
> +        by running the equivalent SQL for your database backend.

you are removing the query, so equivalent to what?
