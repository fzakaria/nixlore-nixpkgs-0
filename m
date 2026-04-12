From: "NooNameR" <NooNameR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: serverConfig never updates when qBittorrent.conf exists.
Date: Sun, 12 Apr 2026 17:17:45 +0000
Message-ID: <503103.c4232031505@nixpkgs.nixlore.dev>
In-Reply-To: <503103@nixpkgs.nixlore.dev>
References: <503103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503103#issuecomment-4232031505
X-GitHub-Login: NooNameR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by that?

so once I deploy my change and start qbit config results in: 
```ini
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
instead of using my nix defined `serverConfig`

so something doesn't right, no errors in logs
