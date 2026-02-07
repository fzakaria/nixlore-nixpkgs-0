From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: create user, group, dataDir only when users use default value
Date: Sat, 07 Feb 2026 20:13:53 +0000
Message-ID: <486488.rc2778021745@nixpkgs.nixlore.dev>
In-Reply-To: <486488.rc2777863233@nixpkgs.nixlore.dev>
References: <486488@nixpkgs.nixlore.dev> <486488.rc2777863233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486488#discussion_r2778021745
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -83,6 +76,7 @@ in
>          User = cfg.user;
>          Group = cfg.group;
>          DynamicUser = false;

I think this PR can keep the old behavior, after that I open a new PR to use DynamicUser.
