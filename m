From: "MoltenMonster" <MoltenMonster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: music folder requres admin / sudo to write into
Date: Tue, 26 May 2026 21:32:45 +0000
Message-ID: <518944.c4549143732@nixpkgs.nixlore.dev>
In-Reply-To: <518944@nixpkgs.nixlore.dev>
References: <518944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518944#issuecomment-4549143732
X-GitHub-Login: MoltenMonster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doing this now

```nix
systemd.services.navidrome.serviceConfig.ProtectHome =  lib.mkForce "tmpfs";
```
