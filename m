From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 16:47:50 +0000
Message-ID: <456521.rc3806131399@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.33fdacd46232@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.33fdacd46232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3806131399
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -94,6 +94,8 @@
>  
>  - [Kvrocks](https://kvrocks.apache.org/), a distributed key value NoSQL database compatible with the Redis protocol. Available as [services.kvrocks](#opt-services.kvrocks.enable).
>  
> +- [Pterodactyl](https://pterodactyl.io), a free, open-source game server management panel. Available as [services.pterodactyl.panel](#opt-services.pterodactyl.panel.enable) and [services.pterodactyl.wings](#opt-services.pterodactyl.wings.enable), a server control plane for Pterodactyl Panel.

It's unadvisable to put it exactly at the bottom, can be more likely to have merge conflicts, docs say to go in a random position on the list.

As long as we don't actually have a conflict we should be able to keep it here
