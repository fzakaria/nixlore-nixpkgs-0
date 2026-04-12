From: "NooNameR" <NooNameR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: serverConfig never updates when qBittorrent.conf exists.
Date: Sun, 12 Apr 2026 17:12:05 +0000
Message-ID: <503103.c4232015709@nixpkgs.nixlore.dev>
In-Reply-To: <503103@nixpkgs.nixlore.dev>
References: <503103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503103#issuecomment-4232015709
X-GitHub-Login: NooNameR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 , my config is resulting in empty config:
```
[root@hommy:/var/lib]# cat /var/lib/qBittorrent/qBittorrent/config/qBittorrent.conf
[BitTorrent]
Session\Port=50005
Session\QueueingSystemEnabled=false
Session\SSL\Port=17454

[LegalNotice]
Accepted=true

[Meta]
MigrationVersion=8

[Preferences]
WebUI\Port=18080
```

so I have to disable it and rely on state file: https://codeberg.org/noonamer/nix-config/src/commit/6f5dacb053023b2d8e6f83e13800040dca997900/machines/hommy/modules/qbittorrent/default.nix#L180
