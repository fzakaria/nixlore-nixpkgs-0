From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: use DynamicUser after 26.05
Date: Thu, 26 Feb 2026 19:23:08 +0000
Message-ID: <494338.rc2860883460@nixpkgs.nixlore.dev>
In-Reply-To: <494338.rc2860054359@nixpkgs.nixlore.dev>
References: <494338@nixpkgs.nixlore.dev> <494338.rc2860054359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494338#discussion_r2860883460
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -59,28 +59,28 @@ in
>        type = types.listOf types.str;
>        default = [ ];
>      };
> +    dynamicUser = lib.mkOption {

This option is specifically tied to whether the NixOS version is at least 26.05, so it can safely remain in 26.11 and beyond without causing any issues.
