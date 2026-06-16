From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Tue, 16 Jun 2026 21:27:00 +0000
Message-ID: <531455.rc3424137290@nixpkgs.nixlore.dev>
In-Reply-To: <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev> <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#discussion_r3424137290
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -463,12 +735,5 @@ in
>      };
>      users.groups.netbox = { };
>      users.groups."${config.services.redis.servers.netbox.user}".members = [ "netbox" ];

We should probably only add netbox as a member when we set `cfg.redis.createLocally`?
