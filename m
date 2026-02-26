From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: use DynamicUser after 26.05
Date: Thu, 26 Feb 2026 16:34:19 +0000
Message-ID: <494338.rc2860054359@nixpkgs.nixlore.dev>
In-Reply-To: <494338.patch.95fc26d18a19@nixpkgs.nixlore.dev>
References: <494338@nixpkgs.nixlore.dev> <494338.patch.95fc26d18a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494338#discussion_r2860054359
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -59,28 +59,28 @@ in
>        type = types.listOf types.str;
>        default = [ ];
>      };
> +    dynamicUser = lib.mkOption {

Maybe add a TODO comment to remove this option after 26.11 or something?
