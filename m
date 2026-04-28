From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Tue, 28 Apr 2026 09:58:05 +0000
Message-ID: <501943.rc3153137944@nixpkgs.nixlore.dev>
In-Reply-To: <501943.rc3053704499@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.rc3053704499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3153137944
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -88,25 +144,26 @@ in
> [...]
> -        ```
> +        one service and one nodes by inserting them into the database manually, e.g.
> +        by running the equivalent SQL for your database backend.
>  
>          {option}`${opt.singleNode.enable}` does this automatically when enabled
>        '';
>  
>        package = lib.mkPackageOption pkgs "syncstorage-rs" { };

Sorry, my opinion changed after looking closer. https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3153128903
